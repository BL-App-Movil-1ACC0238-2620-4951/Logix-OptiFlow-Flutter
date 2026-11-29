import 'package:flutter/widgets.dart';
import 'package:logix_optiflow/features/production/domain/staff_order.dart';
import 'package:logix_optiflow/features/report/domain/report_metrics.dart';
import 'package:intl/intl.dart';
import 'package:logix_optiflow/l10n/generated/app_localizations.dart';
import 'package:logix_optiflow/features/auth/domain/user_role.dart';
import 'package:logix_optiflow/features/searchbooking/domain/appointment.dart';

/// Recursos compartidos por las vistas y sus mensajes de validación.
abstract final class AppText {
  static Locale _locale = const Locale('en', 'US');
  static AppLocalizations _current = lookupAppLocalizations(_locale);
  static Locale get locale => _locale;
  static String get localeName => _locale.toString();
  static AppLocalizations get current => _current;

  static void useLocale(String tag) {
    _locale =
        tag == 'es_419' ? const Locale('es', '419') : const Locale('en', 'US');
    _current = lookupAppLocalizations(_locale);
    Intl.defaultLocale = localeName;
  }

  /// Registra la dependencia de la vista para reconstruirla al cambiar el idioma.
  static void watch(BuildContext context) {
    Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static String workOrderStatus(String code) => switch (code) {
        'PENDING' => current.pending,
        'IN_WORKSHOP' => current.workshopStatus,
        'QUALITY_CONTROL' => current.qualityControlStatus,
        'READY_FOR_DELIVERY' => current.readyForDeliveryStatus,
        'DELIVERED' => current.delivered,
        _ => code,
      };

  /// Los códigos y etiquetas del dominio mantienen su valor al enviarse a la API.
  static String label(String value) => switch (value) {
        "Paciente" => current.patient,
        "Optometrista" => current.optometrist,
        "Asesor de ventas" => current.salesAdvisor,
        "Técnico" => current.technician,
        "Administrador" => current.administrator,
        "Cancelada" => current.canceled2,
        _ => value,
      };
}

extension LocalizedUserRole on UserRole {
  String get localizedLabel => AppText.label(label);
}

extension LocalizedAppointmentStatus on AppointmentStatus {
  String get localizedLabel => switch (this) {
        AppointmentStatus.confirmed => AppText.current.confirmed,
        AppointmentStatus.pending => AppText.current.pending,
        AppointmentStatus.cancelled => AppText.current.canceled2,
        AppointmentStatus.completed => AppText.current.completed,
      };
}

extension LocalizedStaffOrder on StaffOrder {
  String get localizedLabel => AppText.workOrderStatus(status);
}

extension LocalizedReportKind on ReportKind {
  String get localizedLabel => switch (this) {
        ReportKind.sales => AppText.current.salesReportLabel,
        ReportKind.production => AppText.current.production,
        ReportKind.inventory => AppText.current.inventory,
      };
}
