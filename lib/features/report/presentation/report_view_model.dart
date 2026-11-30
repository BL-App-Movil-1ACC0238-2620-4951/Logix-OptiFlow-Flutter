import 'package:logix_optiflow/core/localization/app_text.dart';
import 'package:flutter/foundation.dart';

import 'package:logix_optiflow/core/errors/api_exception.dart';
import 'package:logix_optiflow/core/time/store_time.dart';
import 'package:logix_optiflow/features/auth/presentation/session_view_model.dart';
import 'package:logix_optiflow/features/inventory/application/get_low_stock_alerts_use_case.dart';
import 'package:logix_optiflow/features/production/domain/production_order.dart';
import 'package:logix_optiflow/features/production/presentation/production_view_model.dart';
import 'package:logix_optiflow/features/report/application/export_report_use_case.dart';
import 'package:logix_optiflow/features/report/application/get_monthly_report_use_case.dart';
import 'package:logix_optiflow/features/report/domain/report_metrics.dart';
import 'package:logix_optiflow/features/report/domain/staff_alert.dart';
import 'package:logix_optiflow/features/report/presentation/report_ui_state.dart';

/// Alertas y reportes del administrador.
class ReportViewModel extends ChangeNotifier {
  ReportViewModel({
    required this.session,
    required this.production,
    required this.getLowStockAlertsUseCase,
    required this.getMonthlyReportUseCase,
    required this.exportReportUseCase,
  }) {
    session.addLogoutListener(_reset);
  }

  final SessionViewModel session;
  final ProductionViewModel production;
  final GetLowStockAlertsUseCase getLowStockAlertsUseCase;
  final GetMonthlyReportUseCase getMonthlyReportUseCase;
  final ExportReportUseCase exportReportUseCase;

  ReportUiState _state = ReportUiState(month: _thisMonth());
  ReportUiState get state => _state;
  int _alertsRequest = 0;
  int _reportRequest = 0;

  static DateTime _thisMonth() {
    final today = StoreTime.today();
    return DateTime(today.year, today.month);
  }

  String? get _storeId {
    final id = session.session?.opticalStoreId;
    return id == null || id.isEmpty ? null : id;
  }

  void _emit(ReportUiState value) {
    _state = value;
    notifyListeners();
  }

  void _reset() {
    _alertsRequest++;
    _reportRequest++;
    _emit(ReportUiState(month: _thisMonth()));
  }

  String _message(Object error, String fallback) => error is ApiException ? error.message : fallback;

  /// Stock bajo de la óptica, una alerta por orden atrasada y una si hay pedidos listos.
  List<StaffAlert> get alerts {
    final open = production.productionOrders.where((o) => o.stage != ProductionStage.delivered).toList();
    final ready = open.where((o) => o.stage == ProductionStage.ready).length;
    return [
      for (final item in _state.lowStock)
        StaffAlert(
          kind: AppText.current.inventory, title: item.quantity == 0 ? AppText.current.outOfStock : AppText.current.lowStock, action: AppText.current.replenish, route: '/s/stock/${Uri.encodeComponent(item.sku)}',
          message: AppText.current.hasMinimum((item.name).toString(), (item.quantity).toString(), (item.quantity == 1 ? AppText.current.singleUnit : AppText.current.units).toString(), (item.minimumStock).toString()),
        ),
      for (final order in open.where((o) => o.needsAttention))
        StaffAlert(kind: AppText.current.production, title: AppText.current.delayedOrder, action: AppText.current.viewWorkOrder, route: '/s/work-order/${order.id}',
            message: AppText.current.orderPatientDue(order.code, order.patient, order.due)),
      if (ready > 0)
        StaffAlert(kind: AppText.current.production, title: AppText.current.readyOrders, action: AppText.current.viewOrders, route: '/s/production/READY_FOR_DELIVERY',
            message: ready == 1 ? AppText.current.value1OrderIsWaitingForPickup : AppText.current.ordersAreWaitingForPickup((ready).toString())),
    ];
  }

  Future<void> refreshAlerts() async {
    if (!session.canOpen('/s/alerts')) return;
    final current = session.session;
    final storeId = _storeId;
    final request = ++_alertsRequest;
    bool active() => identical(current, session.session) && request == _alertsRequest;
    _emit(_state.copyWith(alertsLoading: true, alertsError: () => null));
    final orders = production.refreshStaffOrders();
    try {
      if (storeId == null) throw ApiException(AppText.current.yourAccountHasNoAssignedOpticalStore);
      final loaded = await getLowStockAlertsUseCase.execute(storeId);
      if (active()) _state = _state.copyWith(lowStock: loaded);
    } catch (e) {
      if (active()) _state = _state.copyWith(alertsError: () => _message(e, AppText.current.stockAlertsCouldNotBeLoaded));
    }
    await orders;
    if (active()) _emit(_state.copyWith(alertsLoading: false));
  }

  /// Cambia el mes del reporte; no deja pasar del mes actual.
  Future<void> changeMonth(int delta) async {
    final next = DateTime(_state.month.year, _state.month.month + delta);
    if (next.isAfter(_thisMonth())) return;
    _state = _state.copyWith(month: next, exportMessage: () => null, exportError: () => null);
    await refreshReport();
  }

  Future<void> refreshReport() async {
    if (!session.canOpen('/s/reports')) return;
    final current = session.session;
    final month = _state.month;
    final request = ++_reportRequest;
    bool active() => identical(current, session.session) && request == _reportRequest;
    _emit(_state.copyWith(reportLoading: true, reportError: () => null, report: () => null));
    try {
      final report = await getMonthlyReportUseCase.execute(month, _storeId);
      if (active()) _state = _state.copyWith(report: () => report);
    } catch (e) {
      if (active()) _state = _state.copyWith(reportError: () => _message(e, AppText.current.theReportCouldNotBeLoaded));
    } finally {
      if (active()) _emit(_state.copyWith(reportLoading: false));
    }
  }

  /// Pide el CSV del mes; la pantalla lo guarda donde el usuario elija. Devuelve null si falló.
  Future<String?> export(ReportKind kind) async {
    if (_state.exporting != null || !session.canOpen('/s/reports')) return null;
    final current = session.session;
    _emit(_state.copyWith(exporting: () => kind, exportMessage: () => null, exportError: () => null));
    try {
      final csv = await exportReportUseCase.execute(kind, _state.month, _storeId);
      if (identical(current, session.session)) _emit(_state.copyWith(exporting: () => null));
      return csv;
    } catch (e) {
      if (identical(current, session.session)) {
        _emit(_state.copyWith(exporting: () => null, exportError: () => _message(e, AppText.current.theReportCouldNotBeExported)));
      }
      return null;
    }
  }

  /// Resultado de guardar el archivo: null si el usuario canceló el selector.
  void saved(bool? ok) {
    if (ok == null) return;
    _emit(_state.copyWith(
      exportMessage: () => ok ? AppText.current.reportSaved : null,
      exportError: () => ok ? null : AppText.current.theFileCouldNotBeSaved,
    ));
  }
}
