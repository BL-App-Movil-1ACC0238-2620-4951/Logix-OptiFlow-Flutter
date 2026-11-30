import 'package:logix_optiflow/core/localization/app_text.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import 'package:logix_optiflow/core/theme/app_fonts.dart';
import 'package:logix_optiflow/core/time/store_time.dart';
import 'package:logix_optiflow/features/searchbooking/domain/agenda_item.dart';
import 'package:logix_optiflow/core/di/dependency_injection.dart';
import 'package:logix_optiflow/features/searchbooking/presentation/agenda_view_model.dart';
import 'package:logix_optiflow/features/inventory/presentation/catalog_view_model.dart';
import 'package:logix_optiflow/features/searchbooking/presentation/staff_patients_view_model.dart';
import 'package:logix_optiflow/features/production/domain/production_order.dart';
import 'package:logix_optiflow/features/production/presentation/production_view_model.dart';
import 'package:logix_optiflow/features/report/presentation/report_view_model.dart';
import 'package:logix_optiflow/features/auth/presentation/session_view_model.dart';
import 'package:logix_optiflow/features/searchbooking/presentation/store_search_view_model.dart';
import 'package:logix_optiflow/core/theme/app_colors.dart';
import 'package:logix_optiflow/presentation/widgets/chrome.dart';
import 'package:logix_optiflow/presentation/pages/patient/search_screen.dart' show SearchField;
import 'package:logix_optiflow/presentation/widgets/staff_widgets.dart';
import 'package:logix_optiflow/presentation/widgets/frame_photos.dart';
import 'package:logix_optiflow/features/inventory/domain/frame.dart';
import 'package:logix_optiflow/features/inventory/domain/product.dart';

export 'package:logix_optiflow/presentation/pages/staff/staff_admin_screens.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_care_screens.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_evaluation_screen.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_insight_screens.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_inventory_screens.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_record_screen.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_sale_screens.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_scanner_screen.dart';
export 'package:logix_optiflow/presentation/pages/staff/staff_work_order_screen.dart';

String _greeting() {
  final hour = StoreTime.clock(DateTime.now()).hour;
  if (hour >= 5 && hour <= 11) return AppText.current.goodMorning;
  if (hour >= 12 && hour <= 18) return AppText.current.goodAfternoon;
  return AppText.current.goodEvening;
}

String _initialsOf(String name) => name.trim().split(RegExp(r'\s+')).where((s) => s.isNotEmpty).take(2).map((s) => s[0].toUpperCase()).join();

String _agendaDateLabel(DateTime date) => DateFormat.yMMMMEEEEd(AppText.localeName).format(date).toUpperCase();

/// Tarjeta blanca del personal con el borde de Kotlin.
class _StaffCard extends StatelessWidget {
  const _StaffCard({required this.child, this.onTap, this.radius = 18, this.color = AppColors.white, this.border = AppColors.staffBorder, this.padding = const EdgeInsets.all(14)});
  final Widget child;
  final VoidCallback? onTap;
  final double radius;
  final Color color;
  final Color border;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) { AppText.watch(context); return AppCard(onTap: onTap, radius: radius, color: color, borderColor: border, padding: padding, child: child); }
}

class StaffDashboardScreen extends StatefulWidget {
  const StaffDashboardScreen({super.key});
  @override
  State<StaffDashboardScreen> createState() => _StaffDashboardScreenState();
}

class _StaffDashboardScreenState extends State<StaffDashboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      getIt<AgendaViewModel>().refreshStaffOverview();
      if (getIt<SessionViewModel>().canOpen('/s/alerts')) getIt<ReportViewModel>().refreshAlerts();
    });
  }

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final agendaVm = getIt<AgendaViewModel>();
    final productionVm = getIt<ProductionViewModel>();
    final sessionVm = getIt<SessionViewModel>();
    final storesVm = getIt<StoreSearchViewModel>();
    final reportVm = getIt<ReportViewModel>();
    return ListenableBuilder(
      listenable: Listenable.merge([agendaVm, productionVm, sessionVm, storesVm, reportVm]),
      builder: (context, _) {
        final agenda = agendaVm.state.agenda;
        final next = agenda.where((a) => a.status != AgendaStatus.done).firstOrNull;
        final orders = productionVm.productionOrders;
        final canAgenda = sessionVm.canOpen('/s/agenda');
        final canProduction = sessionVm.canOpen('/s/production');
        final actions = [
          if (sessionVm.canOpen('/s/patients/new')) (LucideIcons.users, AppText.current.newPatient2, '/s/patients/new'),
          if (sessionVm.canOpen('/s/scanner')) (LucideIcons.scan, AppText.current.scan, '/s/scanner'),
          if (sessionVm.canOpen('/s/quote')) (LucideIcons.fileText, AppText.current.quotation, '/s/quote'),
          if (sessionVm.canOpen('/s/sale')) (LucideIcons.creditCard, AppText.current.newSale, '/s/quote'),
          if (canProduction && !sessionVm.canOpen('/s/sale')) (LucideIcons.briefcase, AppText.current.workOrders, '/s/production'),
        ];
        return StaffScaffold(
          tab: StaffTab.home,
          topBar: StaffTopBar(
            title: '${_greeting()}, ${sessionVm.firstName}',
            eyebrow: storesVm.staffStoreName,
            trailing: sessionVm.canOpen('/s/alerts') ? StaffBell(onTap: () => context.push('/s/alerts')) : null,
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            children: [
              StaffHero(
                background: AppColors.staffHero,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_agendaDateLabel(agendaVm.state.date), style: AppFonts.inter(fontSize: 11, color: AppColors.slate300, letterSpacing: 1.54)),
                          const SizedBox(height: 10),
                          Text(AppText.current.yourWorkdayAtAGlance, style: AppFonts.inter(fontSize: 21, fontWeight: FontWeight.w700, color: AppColors.white, letterSpacing: -0.9)),
                          const SizedBox(height: 6),
                          Text(AppText.current.everythingIsReadyToGetStarted, style: AppFonts.inter(fontSize: 13, color: AppColors.slate300)),
                        ],
                      ),
                    ),
                    Container(
                      width: 42,
                      height: 42,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(color: AppColors.staffChip, shape: BoxShape.circle),
                      child: Text(sessionVm.initials, style: AppFonts.inter(fontSize: 10, color: AppColors.staffHeader)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (agendaVm.state.error != null) ErrorBanner(agendaVm.state.error),
              if (productionVm.state.error != null) ErrorBanner(productionVm.state.error),
              if (canAgenda || canProduction)
                Row(
                  children: [
                    if (canAgenda)
                      Expanded(
                        child: _StatCard(
                          icon: LucideIcons.calendar,
                          value: '${agenda.length}',
                          title: AppText.current.todaySAppointments,
                          subtitle: AppText.current.pendingCount('${agenda.where((a) => a.status != AgendaStatus.done).length}'),
                          onTap: () => context.go('/s/agenda'),
                        ),
                      ),
                    if (canAgenda && canProduction) const SizedBox(width: 14),
                    if (canProduction)
                      Expanded(
                        child: _StatCard(
                          icon: LucideIcons.briefcase,
                          value: '${orders.where((o) => o.stage != ProductionStage.delivered).length}',
                          title: AppText.current.inProduction,
                          subtitle: AppText.current.awaitingDelivery((orders.where((o) => o.stage == ProductionStage.ready).length).toString()),
                          onTap: () => context.push('/s/production'),
                        ),
                      ),
                  ],
                ),
              if (canAgenda) ...[
                const SizedBox(height: 24),
                StaffSectionTitle(AppText.current.nextConsultation, action: AppText.current.viewAgenda, onAction: () => context.go('/s/agenda')),
                const SizedBox(height: 12),
                if (agendaVm.state.loading && agenda.isEmpty)
                  Text(AppText.current.loadingTheAgenda, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400))
                else if (next == null)
                  Text(AppText.current.thereAreNoMoreAppointmentsToday, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400))
                else
                  _StaffCard(
                    onTap: () => context.push('/s/patient/${next.patientId}'),
                    child: Row(
                      children: [
                        StaffInitials(_initialsOf(next.name)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              StaffPill(switch (next.status) {
                                AgendaStatus.waiting => AppText.current.inTheWaitingRoom2,
                                AgendaStatus.pending => AppText.current.toBeConfirmed,
                                _ => AppText.current.confirmed,
                              }),
                              const SizedBox(height: 4),
                              Text(next.name, style: AppFonts.inter(fontSize: 14, color: AppColors.staffInk)),
                              const SizedBox(height: 4),
                              Text('${next.time} · ${next.service}', style: AppFonts.inter(fontSize: 11, color: AppColors.slate400)),
                            ],
                          ),
                        ),
                        const Icon(LucideIcons.chevronRight, size: 22, color: AppColors.staffInk),
                      ],
                    ),
                  ),
              ],
              if (actions.isNotEmpty) ...[
                const SizedBox(height: 24),
                 StaffSectionTitle(AppText.current.frequentActions),
                const SizedBox(height: 12),
                Row(
                  children: [
                    for (final (i, (icon, label, route)) in actions.indexed) ...[
                      if (i > 0) const SizedBox(width: 10),
                      Expanded(
                        child: _StaffCard(
                          radius: 16,
                          padding: EdgeInsets.zero,
                          onTap: () => context.push(route),
                          child: SizedBox(
                            height: 82,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(icon, size: 22, color: AppColors.staffInk),
                                const SizedBox(height: 7),
                                Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppFonts.inter(fontSize: 10, color: AppColors.staffInk)),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
              if (sessionVm.canOpen('/s/alerts')) ...[
                const SizedBox(height: 18),
                _AlertsCard(
                  stock: reportVm.state.lowStock.length,
                  production: reportVm.alerts.where((a) => a.kind == AppText.current.production).length,
                  onTap: () => context.push('/s/alerts'),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.icon, required this.value, required this.title, required this.subtitle, this.onTap});
  final IconData icon;
  final String value;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    return _StaffCard(
      onTap: onTap,
      child: SizedBox(
        height: 96,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                StaffIconTile(icon),
                const Spacer(),
                Text(value, style: AppFonts.inter(fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.staffInk, height: 1)),
              ],
            ),
            const Spacer(),
            Text(title, style: AppFonts.inter(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.staffInk)),
            const SizedBox(height: 4),
            Text(subtitle, style: AppFonts.inter(fontSize: 11, color: AppColors.slate400)),
          ],
        ),
      ),
    );
  }
}

class _AlertsCard extends StatelessWidget {
  const _AlertsCard({required this.stock, required this.production, required this.onTap});
  final int stock;
  final int production;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final total = stock + production;
    return _StaffCard(
      radius: 16,
      color: AppColors.staffBlue50,
      border: AppColors.staffBlue200,
      onTap: onTap,
      child: Row(
        children: [
          const StaffIconTile(LucideIcons.bell, size: 37, background: AppColors.lavender, color: AppColors.staffInk, radius: 12),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  switch (total) { 0 => AppText.current.noAlertsYet, 1 => AppText.current.value1AlertNeedsAttention, _ => AppText.current.alertsNeedAttention((total).toString()) },
                  style: AppFonts.inter(fontSize: 12, color: AppColors.staffInk),
                ),
                Text(AppText.current.stockProduction((stock).toString(), (production).toString()), style: AppFonts.inter(fontSize: 11, color: AppColors.staffMuted)),
              ],
            ),
          ),
          const Icon(LucideIcons.chevronRight, size: 22, color: AppColors.staffInk),
        ],
      ),
    );
  }
}

/// Rango de la semana mostrada con flechas para ir a la anterior o a la siguiente.
class _WeekNavigator extends StatelessWidget {
  const _WeekNavigator({
    required this.days,
    required this.canGoBack,
    required this.canGoForward,
    required this.showToday,
    required this.onBack,
    required this.onForward,
    required this.onToday,
  });

  final List<DateTime> days;
  final bool canGoBack;
  final bool canGoForward;
  final bool showToday;
  final VoidCallback onBack;
  final VoidCallback onForward;
  final VoidCallback onToday;

  String _label() {
    final first = days.first;
    final last = days.last;
    String month(DateTime d) => DateFormat('MMM', AppText.localeName).format(d).replaceAll('.', '');
    if (first.month == last.month) return '${first.day} – ${last.day} ${month(last)} ${last.year}';
    return '${first.day} ${month(first)} – ${last.day} ${month(last)} ${last.year}';
  }

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    Widget arrow(IconData icon, bool enabled, VoidCallback onTap, String tooltip) => IconButton(
          tooltip: tooltip,
          onPressed: enabled ? onTap : null,
          icon: Icon(icon, size: 20),
          color: AppColors.staffAccent,
          disabledColor: AppColors.slate300,
          visualDensity: VisualDensity.compact,
        );
    return Row(
      children: [
        arrow(LucideIcons.chevronLeft, canGoBack, onBack, AppText.current.previousWeek),
        Expanded(
          child: Column(
            children: [
              Text(_label(), textAlign: TextAlign.center, style: AppFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.staffInk)),
              if (showToday)
                GestureDetector(
                  onTap: onToday,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(AppText.current.backToToday, style: AppFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.staffAccent)),
                  ),
                ),
            ],
          ),
        ),
        arrow(LucideIcons.chevronRight, canGoForward, onForward, AppText.current.nextWeek),
      ],
    );
  }
}

class StaffAgendaScreen extends StatefulWidget {
  const StaffAgendaScreen({super.key});

  @override
  State<StaffAgendaScreen> createState() => _StaffAgendaScreenState();
}

class _StaffAgendaScreenState extends State<StaffAgendaScreen> {
  int filter = 0;
  static List<String> get _weekDays => List.generate(6, (index) => DateFormat('EEE', AppText.localeName).format(DateTime(2026, 11, 23 + index)).replaceAll('.', '').toUpperCase());
  static List<(String, bool Function(AgendaItem))> get _filters => <(String, bool Function(AgendaItem))>[
    (AppText.current.all, (_) => true),
    (AppText.current.waiting, (item) => item.status == AgendaStatus.waiting),
    (AppText.current.confirmed2, (item) => item.status == AgendaStatus.confirmed),
    (AppText.current.pickups, (item) => item.status == AgendaStatus.pickup),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) getIt<AgendaViewModel>().refreshStaffAgenda(); });
  }

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final agendaVm = getIt<AgendaViewModel>();
    final sessionVm = getIt<SessionViewModel>();
    final storesVm = getIt<StoreSearchViewModel>();
    return ListenableBuilder(
      listenable: Listenable.merge([agendaVm, sessionVm, storesVm]),
      builder: (context, _) {
        final agenda = agendaVm.state.agenda;
        final date = agendaVm.state.date;
        final days = agendaVm.agendaWeek;
        final waiting = agenda.where((a) => a.status == AgendaStatus.waiting).toList();
        final done = agenda.where((a) => a.status == AgendaStatus.done).length;
        final predicate = _filters[filter].$2;
        final next = agenda.where((a) => a.status != AgendaStatus.waiting && predicate(a)).toList();
        final isToday = StoreTime.isoDay(date) == StoreTime.isoDay(StoreTime.today());
        return StaffScaffold(
          tab: StaffTab.agenda,
          topBar: StaffTopBar(
            title: AppText.current.appointmentsAndAgenda,
            eyebrow: storesVm.staffStoreName,
            trailing: sessionVm.canOpen('/s/alerts') ? StaffBell(onTap: () => context.push('/s/alerts')) : null,
          ),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 90),
                children: [
                  StaffHero(
                    background: const Color(0xFF242E78),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_agendaDateLabel(date), style: AppFonts.inter(fontSize: 9, color: AppColors.slate300, letterSpacing: 1.2)),
                              const SizedBox(height: 8),
                              Text(
                                '${agenda.length == 1 ? AppText.current.onePatientCount('${agenda.length}') : AppText.current.patientsCount('${agenda.length}')}${isToday ? ' ${AppText.current.todayLower}' : ''}',
                                style: AppFonts.inter(fontSize: 20, color: AppColors.white),
                              ),
                              const SizedBox(height: 8),
                              Text(AppText.current.consultationsCompletedInTheWaitingRoom((done).toString(), (waiting.length).toString()), style: AppFonts.inter(fontSize: 11, color: AppColors.slate300)),
                            ],
                          ),
                        ),
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: AppColors.staffChip, borderRadius: BorderRadius.circular(10)),
                          child: Text('${agenda.length}', style: AppFonts.inter(fontSize: 13, color: AppColors.staffHeader)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  _WeekNavigator(
                    days: days,
                    canGoBack: agendaVm.canShowPreviousWeek && !agendaVm.state.loading,
                    canGoForward: agendaVm.canShowNextWeek && !agendaVm.state.loading,
                    showToday: agendaVm.weekOffset != 0,
                    onBack: () => agendaVm.shiftAgendaWeek(-1),
                    onForward: () => agendaVm.shiftAgendaWeek(1),
                    onToday: agendaVm.showTodayAgenda,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      for (var i = 0; i < days.length; i++) ...[
                        if (i > 0) const SizedBox(width: 8),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => agendaVm.refreshStaffAgenda(date: days[i]),
                            child: Builder(builder: (context) {
                              final selected = StoreTime.isoDay(days[i]) == StoreTime.isoDay(date);
                              return Container(
                                height: 56,
                                decoration: BoxDecoration(color: selected ? AppColors.staffAccent : AppColors.white, borderRadius: BorderRadius.circular(12)),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(_weekDays[i], style: AppFonts.inter(fontSize: 8, color: selected ? AppColors.white : AppColors.staffInk)),
                                    Text('${days[i].day}', style: AppFonts.inter(fontSize: 16, color: selected ? AppColors.white : AppColors.staffInk)),
                                  ],
                                ),
                              );
                            }),
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 14),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (final (i, (label, test)) in _filters.indexed) ...[
                          if (i > 0) const SizedBox(width: 8),
                          StaffChip('$label (${agenda.where(test).length})', selected: filter == i, onTap: () => setState(() => filter = i)),
                        ],
                      ],
                    ),
                  ),
                  if (filter != 0) ...[
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(LucideIcons.listFilter, size: 14, color: AppColors.staffAccent),
                        const SizedBox(width: 6),
                        Text(AppText.current.activeFilter((_filters[filter].$1.toLowerCase()).toString()), style: AppFonts.inter(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.staffAccent)),
                      ],
                    ),
                  ],
                  if (agendaVm.state.loading) ...[
                    const SizedBox(height: 16),
                    Text(AppText.current.loadingTheAgenda, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400)),
                  ],
                  if (agendaVm.state.error != null) ...[
                    const SizedBox(height: 16),
                    ErrorBanner(agendaVm.state.error),
                    TextButton(onPressed: agendaVm.refreshStaffAgenda, child:  Text(AppText.current.retry)),
                  ],
                  if (filter == 0 || filter == 1) ...[
                    const SizedBox(height: 26),
                     StaffSectionTitle(AppText.current.inTheWaitingRoom2, action: AppText.current.room1),
                    const SizedBox(height: 12),
                    for (final item in waiting)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _StaffCard(
                          child: Column(
                            children: [
                              GestureDetector(
                                onTap: () => context.push('/s/patient/${item.patientId}'),
                                child: Row(
                                  children: [
                                    StaffInitials(_initialsOf(item.name)),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                           StaffPill(AppText.current.inTheWaitingRoom, icon: LucideIcons.clock),
                                          const SizedBox(height: 4),
                                          Text(item.name, style: AppFonts.inter(fontSize: 14, color: AppColors.staffInk)),
                                          const SizedBox(height: 4),
                                          Text('${item.time} · ${item.service}', style: AppFonts.inter(fontSize: 11, color: AppColors.slate400)),
                                        ],
                                      ),
                                    ),
                                    const Icon(LucideIcons.chevronRight, size: 20, color: AppColors.staffInk),
                                  ],
                                ),
                              ),
                              if (sessionVm.canOpen('/s/clinical') && item.appointmentId != null) ...[
                                const SizedBox(height: 14),
                                StaffButton(
                                  label: AppText.current.startClinicalConsultation,
                                  icon: LucideIcons.eye,
                                  height: 48,
                                  onPressed: () => context.push(Uri(path: '/s/clinical', queryParameters: {'patientId': item.patientId, 'appointmentId': item.appointmentId!}).toString()),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                  ],
                  if (filter != 1) ...[
                    const SizedBox(height: 26),
                    StaffSectionTitle(AppText.current.nextAppointments, action: AppText.current.awaitingConsultation((next.length).toString())),
                    const SizedBox(height: 12),
                    for (final item in next)
                      Padding(padding: const EdgeInsets.only(bottom: 10), child: _AgendaRow(item, onTap: () => context.push('/s/patient/${item.patientId}'))),
                  ],
                ],
              ),
              Positioned(
                right: 16,
                bottom: 22,
                child: StaffFab(text: AppText.current.newAppointment, onTap: () => context.push('/s/appointments/new')),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _AgendaRow extends StatelessWidget {
  const _AgendaRow(this.item, {required this.onTap});
  final AgendaItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    return _StaffCard(
      onTap: onTap,
      child: Row(
        children: [
          Container(
            width: 66,
            height: 60,
            decoration: BoxDecoration(color: AppColors.staffChip, borderRadius: BorderRadius.circular(12)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(item.time, style: AppFonts.inter(fontSize: 15, color: AppColors.staffInk)),
                Text(item.duration, style: AppFonts.inter(fontSize: 9, color: AppColors.staffMuted)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                switch (item.status) {
                  AgendaStatus.confirmed =>  StaffPill(AppText.current.confirmed),
                  AgendaStatus.pending =>  StaffPill(AppText.current.toBeConfirmed, icon: LucideIcons.clock),
                  AgendaStatus.pickup =>  StaffPill(AppText.current.pickup, icon: LucideIcons.package),
                  _ =>  StaffPill(AppText.current.completed),
                },
                const SizedBox(height: 4),
                Text(item.name, style: AppFonts.inter(fontSize: 14, color: AppColors.staffInk)),
                const SizedBox(height: 4),
                Text(item.service, style: AppFonts.inter(fontSize: 11, color: AppColors.slate400)),
              ],
            ),
          ),
          const Icon(LucideIcons.chevronRight, size: 20, color: AppColors.staffInk),
        ],
      ),
    );
  }
}

class StaffPatientsScreen extends StatefulWidget {
  const StaffPatientsScreen({super.key});

  @override
  State<StaffPatientsScreen> createState() => _StaffPatientsScreenState();
}

class _StaffPatientsScreenState extends State<StaffPatientsScreen> {
  String query = '';
  int filter = 0;
  static const tints = [AppColors.lavender, Color(0xFFDBEAFE), Color(0xFFF3F4FF), Color(0xFFE0E7FF)];
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) getIt<AgendaViewModel>().refreshStaffOverview(); });
  }

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final agendaVm = getIt<AgendaViewModel>();
    final patientsVm = getIt<StaffPatientsViewModel>();
    final productionVm = getIt<ProductionViewModel>();
    return ListenableBuilder(
      listenable: Listenable.merge([agendaVm, patientsVm, productionVm]),
      builder: (context, _) {
        final patients = patientsVm.state.patients.where((patient) {
          final q = query.trim().toLowerCase();
          final matches = filter == 0 || (filter == 1 && agendaVm.waitingPatientIds.contains(patient.id)) || (filter == 2 && productionVm.workshopPatientIds.contains(patient.id));
          return matches && (q.isEmpty || patient.fullName.toLowerCase().contains(q) || patient.email.toLowerCase().contains(q) || patient.phone.contains(q));
        }).toList();
        final waitingCount = patientsVm.state.patients.where((p) => agendaVm.waitingPatientIds.contains(p.id)).length;
        final workshopCount = patientsVm.state.patients.where((p) => productionVm.workshopPatientIds.contains(p.id)).length;
        final chips = [AppText.current.all3((patientsVm.state.patients.length).toString()), AppText.current.inConsultation((waitingCount).toString()), AppText.current.inTheWorkshop((workshopCount).toString())];
        return StaffScaffold(
          tab: StaffTab.patients,
          topBar: StaffTopBar(
            title: AppText.current.patients,
            trailing: StaffCircleAction(icon: LucideIcons.plus, onTap: () => context.push('/s/patients/new')),
          ),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                children: [
                  StaffHero(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(AppText.current.patientRecords, style: AppFonts.inter(fontSize: 18, color: AppColors.white)),
                        const SizedBox(height: 8),
                        Text(AppText.current.upToDateEyeExaminationRecordsPrescriptionsAnd, style: AppFonts.inter(fontSize: 11, color: AppColors.slate300)),
                        const SizedBox(height: 22),
                        Row(
                          children: [
                            Expanded(child: _StatColumn('${patientsVm.state.patients.length}', AppText.current.totalPatients)),
                            Expanded(child: _StatColumn('${patientsVm.newPatientsThisMonth}', AppText.current.newThisMonth, color: const Color(0xFF34D399))),
                            Expanded(child: _StatColumn(patientsVm.state.patientsWithRecords?.toString() ?? '—', AppText.current.withACurrentClinicalRecord)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SearchField(controller: _search, placeholder: AppText.current.searchByNameEmailOrPhone, onChanged: (value) => setState(() => query = value)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var i = 0; i < chips.length; i++) ...[
                          if (i > 0) const SizedBox(width: 8),
                          StaffChip(chips[i], selected: filter == i, onTap: () => setState(() => filter = i)),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 26),
                   StaffSectionTitle(AppText.current.recentPatients, action: AppText.current.sortByDate),
                  const SizedBox(height: 12),
                  if (patientsVm.state.loading && patientsVm.state.patients.isEmpty)
                    Text(AppText.current.loadingPatients, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400)),
                  if (patientsVm.state.error != null) ...[
                    ErrorBanner(patientsVm.state.error),
                    TextButton(onPressed: patientsVm.refreshStaffPatients, child:  Text(AppText.current.retry)),
                  ],
                  if (patientsVm.state.summaryError != null) ...[
                    ErrorBanner(patientsVm.state.summaryError),
                    const SizedBox(height: 12),
                  ],
                  if (!patientsVm.state.loading && patientsVm.state.error == null && patients.isEmpty)
                    Text(AppText.current.noPatientsMatchThoseCriteria, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400)),
                  for (var index = 0; index < patients.length; index++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _StaffCard(
                        onTap: () => context.push('/s/patient/${patients[index].id}'),
                        child: Row(
                          children: [
                            StaffInitials(patients[index].initials, size: 52, background: tints[index % tints.length], fontSize: 14),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(patients[index].fullName, style: AppFonts.inter(fontSize: 14, color: AppColors.staffInk)),
                                  const SizedBox(height: 3),
                                  Text(patients[index].email, style: AppFonts.inter(fontSize: 11, color: AppColors.slate400)),
                                  const SizedBox(height: 3),
                                  Text(patients[index].note, style: AppFonts.inter(fontSize: 11, color: AppColors.slate400)),
                                ],
                              ),
                            ),
                            const Icon(LucideIcons.chevronRight, size: 20, color: AppColors.staffInk),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
              Positioned(
                right: 16,
                bottom: 22,
                child: StaffFab(text: AppText.current.newPatient2, onTap: () => context.push('/s/patients/new')),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatColumn extends StatelessWidget {
  const _StatColumn(this.value, this.label, {this.color = AppColors.white});
  final String value;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(value, style: AppFonts.inter(fontSize: 18, color: color)),
        const SizedBox(height: 4),
        Text(label, style: AppFonts.inter(fontSize: 9, color: AppColors.slate300)),
      ],
    );
  }
}

class StaffInventoryScreen extends StatefulWidget {
  const StaffInventoryScreen({super.key});
  @override
  State<StaffInventoryScreen> createState() => _StaffInventoryScreenState();
}

class _StaffInventoryScreenState extends State<StaffInventoryScreen> {
  final _search = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      getIt<CatalogViewModel>().refreshInventory();
      getIt<StoreSearchViewModel>().loadStores();
      if (getIt<SessionViewModel>().canOpen('/s/production')) getIt<ProductionViewModel>().refreshStaffOrders();
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  /// Se recarga al volver de una reposición o de una montura nueva.
  Future<void> _open(String path) async {
    await context.push(path);
    if (mounted) getIt<CatalogViewModel>().refreshInventory();
  }

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final catalogVm = getIt<CatalogViewModel>();
    final sessionVm = getIt<SessionViewModel>();
    final storesVm = getIt<StoreSearchViewModel>();
    final productionVm = getIt<ProductionViewModel>();
    return ListenableBuilder(
      listenable: Listenable.merge([catalogVm, sessionVm, storesVm, productionVm]),
      builder: (context, _) {
        final state = catalogVm.state;
        final all = state.products;
        final q = _search.text.trim().toLowerCase();
        final rows = q.isEmpty
            ? all
            : all.where((item) {
                final frame = catalogVm.frameById(item.sku);
                return [item.name, item.sku, frame?.color, frame?.material].whereType<String>().any((v) => v.toLowerCase().contains(q));
              }).toList();
        final total = all.fold<int>(0, (sum, item) => sum + item.available);
        final low = all.where((item) => item.minimumStock != null && item.available <= item.minimumStock!).length;
        final canProduction = sessionVm.canOpen('/s/production');
        final open = productionVm.productionOrders.where((o) => o.stage != ProductionStage.delivered).toList();
        final actions = [
          if (sessionVm.canOpen('/s/inventory/new')) (LucideIcons.plus, AppText.current.newFrame, '/s/inventory/new'),
          if (sessionVm.canOpen('/s/movement')) (LucideIcons.box, AppText.current.addStock, '/s/movement'),
          if (sessionVm.canOpen('/s/alerts')) (LucideIcons.bell, AppText.current.alerts, '/s/alerts'),
          if (canProduction) (LucideIcons.fileText, AppText.current.workOrders, '/s/production'),
        ];
        return StaffScaffold(
          tab: StaffTab.inventory,
          topBar: StaffTopBar(title: AppText.current.inventory, trailing: StaffCircleAction(icon: LucideIcons.scan, onTap: () => context.push('/s/scanner'))),
          body: RefreshIndicator(
            onRefresh: catalogVm.refreshInventory,
            child: ListView(physics: const AlwaysScrollableScrollPhysics(), padding: const EdgeInsets.fromLTRB(16, 16, 16, 28), children: [
              StaffHero(
                radius: 20,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
                child: Row(children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(AppText.current.stockControl((storesVm.staffStoreName.toUpperCase()).toString()), maxLines: 1, overflow: TextOverflow.ellipsis,
                          style: AppFonts.inter(fontSize: 8, color: AppColors.slate300, letterSpacing: 1)),
                      const SizedBox(height: 8),
                      Text(AppText.current.catalogAndStock, style: AppFonts.inter(fontSize: 18, color: AppColors.white)),
                      const SizedBox(height: 6),
                      Text(AppText.current.modelsInTheChainSCatalog((all.length).toString()), style: AppFonts.inter(fontSize: 10, color: AppColors.slate300)),
                    ]),
                  ),
                  const Icon(LucideIcons.layoutGrid, size: 44, color: AppColors.staffSubtle),
                ]),
              ),
              const SizedBox(height: 12),
              Row(children: [
                Expanded(
                  child: _StatCard(
                    icon: LucideIcons.eye,
                    value: '$total',
                    title: AppText.current.inStock,
                    subtitle: AppText.current.toReplenish((low).toString()),
                    onTap: sessionVm.canOpen('/s/alerts') ? () => context.push('/s/alerts') : null,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: canProduction
                      ? _StatCard(
                          icon: LucideIcons.briefcase,
                          value: '${open.length}',
                          title: AppText.current.workshopLab,
                          subtitle: AppText.current.delayed2((open.where((o) => o.needsAttention).length).toString()),
                          onTap: () => context.push('/s/production'),
                        )
                      : _StatCard(
                          icon: LucideIcons.briefcase,
                          value: '${all.where((item) => item.available == 0).length}',
                          title: AppText.current.outOfStock,
                          subtitle: AppText.current.modelsOutOfStockHere,
                        ),
                ),
              ]),
              const SizedBox(height: 12),
              SearchField(controller: _search, placeholder: AppText.current.searchModelSkuOrColor, onChanged: (_) => setState(() {})),
              const SizedBox(height: 26),
              StaffSectionTitle(AppText.current.catalog((rows.length).toString(), (rows.length == 1 ? 'modelo' : 'modelos').toString())),
              const SizedBox(height: 12),
              if (state.inventoryLoading && all.isEmpty)
                Text(AppText.current.loading, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400))
              else if (state.inventoryError != null) ...[
                Text(state.inventoryError!, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400)),
                TextButton(onPressed: catalogVm.refreshInventory, child:  Text(AppText.current.retry)),
              ] else if (rows.isEmpty)
                Text(AppText.current.noFramesMatchYourSearch, style: AppFonts.inter(fontSize: 12, color: AppColors.slate400)),
              for (var i = 0; i < rows.length; i += 2) ...[
                IntrinsicHeight(
                  child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    for (final item in rows.skip(i).take(2)) ...[
                      if (item != rows[i]) const SizedBox(width: 14),
                      Expanded(child: _ProductCard(item, catalogVm.frameById(item.sku), onTap: () => _open('/s/product/${Uri.encodeComponent(item.sku)}'))),
                    ],
                    if (i + 1 >= rows.length) ...[const SizedBox(width: 14), const Expanded(child: SizedBox())],
                  ]),
                ),
                const SizedBox(height: 14),
              ],
              if (actions.isNotEmpty) ...[
                const SizedBox(height: 14),
                 StaffSectionTitle(AppText.current.quickActions),
                const SizedBox(height: 12),
                Row(children: [
                  for (final (index, (icon, label, path)) in actions.indexed) ...[
                    if (index > 0) const SizedBox(width: 10),
                    Expanded(
                      child: _StaffCard(
                        radius: 16,
                        padding: EdgeInsets.zero,
                        onTap: () => _open(path),
                        child: SizedBox(
                          height: 82,
                          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Icon(icon, size: 22, color: AppColors.staffInk),
                            const SizedBox(height: 7),
                            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppFonts.inter(fontSize: 10, color: AppColors.staffInk)),
                          ]),
                        ),
                      ),
                    ),
                  ],
                ]),
              ],
            ]),
          ),
        );
      },
    );
  }
}

/// Etiqueta del stock de una montura en la óptica.
String _stockTag(ProductItem item) => item.available == 0
    ? AppText.current.outOfStock
    : item.minimumStock != null && item.available <= item.minimumStock!
        ? AppText.current.lowStock
        : AppText.current.available;

class _ProductCard extends StatelessWidget {
  const _ProductCard(this.item, this.frame, {required this.onTap});
  final ProductItem item;
  final FrameItem? frame;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final tag = _stockTag(item);
    final detail = [frame?.color, frame?.material].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    return _StaffCard(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 14),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.asset(framePhotoFor(item.sku), height: 92, width: double.infinity, fit: BoxFit.cover),
        ),
        const SizedBox(height: 10),
        StaffPill(tag, icon: tag == AppText.current.available ? LucideIcons.check : LucideIcons.bell),
        const SizedBox(height: 8),
        Text(item.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppFonts.inter(fontSize: 13, color: AppColors.staffInk)),
        const SizedBox(height: 4),
        Text(detail.isEmpty ? item.sku : detail, maxLines: 1, overflow: TextOverflow.ellipsis, style: AppFonts.inter(fontSize: 9, color: AppColors.slate400)),
        const Spacer(),
        const SizedBox(height: 14),
        Row(children: [
          Expanded(child: Text(item.price, style: AppFonts.inter(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.staffInk))),
          Text('${item.available} disp.', style: AppFonts.inter(fontSize: 9, color: item.available == 0 ? AppColors.errorRed : AppColors.staffGreen)),
        ]),
      ]),
    );
  }
}
class StaffMoreScreen extends StatelessWidget {
  const StaffMoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final sessionVm = getIt<SessionViewModel>();
    final productionVm = getIt<ProductionViewModel>();
    return ListenableBuilder(
      listenable: Listenable.merge([sessionVm, productionVm]),
      builder: (context, _) {
        final openOrders = productionVm.state.orders.where((o) => o.status != 'DELIVERED').length;
        return StaffScaffold(
          tab: StaffTab.more,
          topBar:  StaffTopBar(title: AppText.current.moreTools),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text(AppText.current.operation, style: AppFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.staffInk)),
              const SizedBox(height: 8),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    if (sessionVm.canOpen('/s/sale')) _Tool(Icons.credit_card, AppText.current.salesAndPayments, AppText.current.historyAndNewSale, () => context.push('/s/sale')),
                    if (sessionVm.canOpen('/s/quote')) _Tool(Icons.description_outlined, AppText.current.quotations, AppText.current.pendingAndSent, () => context.push('/s/quote')),
                    if (sessionVm.canOpen('/s/production')) _Tool(Icons.work_outline, AppText.current.workOrders2, AppText.current.productionAndDeliveries, () => context.push('/s/production'), badge: openOrders > 0 ? '$openOrders' : null),
                    if (sessionVm.canOpen('/s/clinical')) _Tool(Icons.visibility_outlined, AppText.current.clinicalCare, AppText.current.examinationAndPrescription, () => context.push('/s/clinical')),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Text(AppText.current.management, style: AppFonts.inter(fontSize: 18, fontWeight: FontWeight.w700, color: AppColors.staffInk)),
              const SizedBox(height: 8),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    if (sessionVm.canOpen('/s/alerts')) _Tool(Icons.notifications_none, AppText.current.alerts, AppText.current.criticalStockAndOrders, () => context.push('/s/alerts')),
                    if (sessionVm.canOpen('/s/reports')) _Tool(Icons.bar_chart, AppText.current.reports, AppText.current.thisMonthSSalesProductionAndInventory, () => context.push('/s/reports')),
                    if (sessionVm.canOpen('/s/admin/staff')) _Tool(Icons.person_outline, AppText.current.staff, AppText.current.accountsRolesAndAccess, () => context.push('/s/admin/staff')),
                    if (sessionVm.canOpen('/s/admin/suppliers')) _Tool(Icons.inventory_2_outlined, AppText.current.suppliers, null, () => context.push('/s/admin/suppliers')),
                    if (sessionVm.canOpen('/s/admin/schedule')) _Tool(Icons.calendar_today_outlined, AppText.current.openingHours, AppText.current.openTimeSlotsForBooking, () => context.push('/s/admin/schedule')),
                    _Tool(Icons.settings_outlined, AppText.current.settingsAndPermissions, sessionVm.session?.role.localizedLabel, () => context.push('/s/settings')),
                    _Tool(Icons.help_outline, AppText.current.helpAndDocumentation, null, () => context.push('/s/info/help')),
                    _Tool(Icons.logout, AppText.current.signOut, sessionVm.session?.email, () async { await sessionVm.logout(); }),
                  ],
                ),
              ),
            ],
          ),
        );
        },
    );
  }
}

class _Tool extends StatelessWidget {
  const _Tool(this.icon, this.title, this.subtitle, this.onTap, {this.badge});
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    return ListTile(
      onTap: onTap,
      leading: IconTile(icon: icon, background: const Color(0xFFEEF2FF), color: AppColors.staffAccent),
      title: Text(title, style: AppFonts.inter(color: AppColors.staffInk)),
      subtitle: subtitle == null ? null : Text(subtitle!),
      trailing: badge == null ? const Icon(Icons.chevron_right) : CircleAvatar(radius: 12, backgroundColor: AppColors.staffAccent, child: Text(badge!, style: const TextStyle(color: AppColors.white, fontSize: 11))),
    );
  }
}
