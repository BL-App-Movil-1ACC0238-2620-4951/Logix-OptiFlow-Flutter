import 'package:logix_optiflow/core/localization/app_text.dart';
import 'package:logix_optiflow/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:go_router/go_router.dart';

import 'package:logix_optiflow/core/theme/app_fonts.dart';
import 'package:logix_optiflow/presentation/pages/auth/auth_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/appointments_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/booking_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/catalog_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/extra_screens.dart';
import 'package:logix_optiflow/presentation/pages/patient/home_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/notifications_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/orders_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/account_screens.dart';
import 'package:logix_optiflow/presentation/pages/patient/purchases_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/profile_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/search_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/store_map_screen.dart';
import 'package:logix_optiflow/presentation/pages/patient/try_on_screen.dart';
import 'package:logix_optiflow/presentation/pages/staff/staff_screens.dart';
import 'package:logix_optiflow/core/di/dependency_injection.dart';
import 'package:logix_optiflow/features/auth/presentation/session_view_model.dart';
import 'package:logix_optiflow/features/notification/presentation/push_notifications_view_model.dart';
import 'package:logix_optiflow/presentation/navigation/route_access.dart';
import 'package:logix_optiflow/core/theme/app_colors.dart';

class OptiFlowApp extends StatefulWidget {
  const OptiFlowApp({super.key});

  @override
  State<OptiFlowApp> createState() => _OptiFlowAppState();
}

class _OptiFlowAppState extends State<OptiFlowApp> {
  late final GoRouter _router = GoRouter(
    initialLocation: '/',
    refreshListenable: getIt<SessionViewModel>(),
    redirect: (context, state) async {
      final session = getIt<SessionViewModel>();
      await session.bootstrap();
      return routeRedirect(session.session, state.uri);
    },
    routes: [
      GoRoute(path: '/', builder: (_, __) => const _BootScreen()),
      GoRoute(path: '/auth', builder: (_, __) => const AuthScreen()),
      GoRoute(path: '/p/home', builder: (_, __) => const HomeScreen()),
      GoRoute(path: '/p/search', builder: (_, __) => const SearchScreen()),
      GoRoute(
          path: '/p/search/map', builder: (_, __) => const StoreMapScreen()),
      GoRoute(
          path: '/p/appointments',
          builder: (_, __) => const AppointmentsScreen()),
      GoRoute(path: '/p/orders', builder: (_, __) => const OrdersScreen()),
      GoRoute(
          path: '/p/purchases', builder: (_, __) => const PurchasesScreen()),
      GoRoute(path: '/p/profile', builder: (_, __) => const ProfileScreen()),
      GoRoute(
          path: '/p/profile/edit',
          builder: (_, __) => const EditProfileScreen()),
      GoRoute(
          path: '/p/info/:topic',
          builder: (_, state) =>
              InfoScreen(topic: InfoTopic.from(state.pathParameters['topic']))),
      GoRoute(
          path: '/p/notifications',
          builder: (_, __) => const NotificationsScreen()),
      GoRoute(path: '/p/catalog', builder: (_, __) => const CatalogScreen()),
      GoRoute(
          path: '/p/frame/:id',
          builder: (_, state) =>
              FrameDetailScreen(id: state.pathParameters['id']!)),
      GoRoute(
          path: '/p/tryon/:id',
          builder: (_, state) => TryOnScreen(id: state.pathParameters['id']!)),
      GoRoute(
          path: '/p/prescription',
          builder: (_, __) => const PrescriptionScreen()),
      GoRoute(
          path: '/p/prescriptions',
          builder: (_, __) => const PrescriptionListScreen()),
      GoRoute(
          path: '/p/prescriptions/:id',
          builder: (_, state) =>
              PrescriptionScreen(recordId: state.pathParameters['id']!)),
      GoRoute(
          path: '/p/appointment/:id',
          builder: (_, state) =>
              AppointmentDetailScreen(id: state.pathParameters['id']!)),
      GoRoute(
          path: '/p/reschedule/:id',
          builder: (_, state) =>
              RescheduleScreen(id: state.pathParameters['id']!)),
      GoRoute(
        path: '/p/book',
        builder: (_, state) =>
            BookingScreen(storeId: state.uri.queryParameters['storeId']),
      ),
      GoRoute(
          path: '/p/order/:id',
          builder: (_, state) =>
              OrderTrackingScreen(id: state.pathParameters['id']!)),
      GoRoute(path: '/p/history', builder: (_, __) => const HistoryScreen()),
      GoRoute(
        path: '/p/settings',
        builder: (_, state) =>
            SettingsScreen(staff: state.uri.queryParameters['staff'] == 'true'),
      ),
      GoRoute(
          path: '/s/home', builder: (_, __) => const StaffDashboardScreen()),
      GoRoute(
          path: '/s/info/:topic',
          builder: (_, state) => InfoScreen(
              topic: InfoTopic.from(state.pathParameters['topic']),
              staff: true)),
      GoRoute(
          path: '/s/settings',
          builder: (_, __) => const SettingsScreen(staff: true)),
      GoRoute(path: '/s/agenda', builder: (_, __) => const StaffAgendaScreen()),
      GoRoute(
          path: '/s/patients', builder: (_, __) => const StaffPatientsScreen()),
      GoRoute(
          path: '/s/inventory',
          builder: (_, __) => const StaffInventoryScreen()),
      GoRoute(path: '/s/more', builder: (_, __) => const StaffMoreScreen()),
      GoRoute(
          path: '/s/patients/new',
          builder: (_, __) => const NewPatientScreen()),
      GoRoute(
          path: '/s/patient/:id',
          builder: (_, state) =>
              StaffPatientRecordScreen(id: state.pathParameters['id']!)),
      GoRoute(
          path: '/s/appointments/new',
          builder: (_, state) => NewAppointmentScreen(
              patientId: state.uri.queryParameters['patientId'])),
      GoRoute(
          path: '/s/clinical',
          builder: (_, state) => ClinicalCareScreen(
              patientId: state.uri.queryParameters['patientId'],
              appointmentId: state.uri.queryParameters['appointmentId'])),
      GoRoute(
          path: '/s/evaluation',
          builder: (_, state) => VisualEvaluationScreen(
              patientId: state.uri.queryParameters['patientId'],
              appointmentId: state.uri.queryParameters['appointmentId'])),
      GoRoute(
          path: '/s/production', builder: (_, __) => const ProductionScreen()),
      GoRoute(
          path: '/s/production/:stage',
          builder: (_, state) =>
              ProductionScreen(initialStage: state.pathParameters['stage'])),
      GoRoute(
          path: '/s/work-order/:id',
          builder: (_, state) =>
              WorkOrderScreen(orderId: state.pathParameters['id']!)),
      GoRoute(
          path: '/s/quote',
          builder: (_, state) =>
              QuoteScreen(patientId: state.uri.queryParameters['patientId'])),
      GoRoute(
          path: '/s/sale',
          builder: (_, state) => ConfirmSaleScreen(
              patientId: state.uri.queryParameters['patientId'],
              saleId: state.uri.queryParameters['saleId'])),
      GoRoute(
          path: '/s/sale/done',
          builder: (_, state) => ConfirmSaleScreen(
              patientId: state.uri.queryParameters['patientId'],
              saleId: state.uri.queryParameters['saleId'])),
      GoRoute(path: '/s/scanner', builder: (_, __) => const ScannerScreen()),
      GoRoute(
          path: '/s/product/:id',
          builder: (_, state) =>
              ProductDetailScreen(id: state.pathParameters['id']!)),
      GoRoute(
          path: '/s/stock/:id',
          builder: (_, state) =>
              StockManagementScreen(id: state.pathParameters['id']!)),
      GoRoute(
          path: '/s/inventory/new', builder: (_, __) => const NewFrameScreen()),
      GoRoute(
          path: '/s/movement',
          builder: (_, state) =>
              NewMovementScreen(sku: state.uri.queryParameters['sku'])),
      GoRoute(path: '/s/alerts', builder: (_, __) => const AlertsScreen()),
      GoRoute(path: '/s/reports', builder: (_, __) => const ReportsScreen()),
      GoRoute(
          path: '/s/admin/staff',
          builder: (_, __) => const StaffMembersScreen()),
      GoRoute(
          path: '/s/admin/suppliers',
          builder: (_, __) => const SuppliersScreen()),
      GoRoute(
          path: '/s/admin/schedule',
          builder: (_, __) => const ScheduleScreen()),
    ],
  );

  @override
  void initState() {
    super.initState();
    // Al tocar un aviso push se abre Notificaciones.
    getIt<PushNotificationsViewModel>()
        .start(() => _router.go('/p/notifications'));
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text =
        AppFonts.textTheme(ThemeData.light(useMaterial3: true).textTheme);
    return ListenableBuilder(
      listenable: getIt<SessionViewModel>(),
      builder: (context, _) => MaterialApp.router(
        title: 'OptiFlow',
        debugShowCheckedModeBanner: false,
        locale: AppText.locale,
        supportedLocales: const [Locale('en', 'US'), Locale('es', '419')],
        localizationsDelegates: [
          AppLocalizations.delegate,
          ...GlobalMaterialLocalizations.delegates
        ],
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.screenBg,
          colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.electric,
              primary: AppColors.electric,
              surface: AppColors.screenBg),
          textTheme: text,
          inputDecorationTheme:
              const InputDecorationTheme(border: OutlineInputBorder()),
          // Fundido entre pantallas en todas las plataformas, como el NavHost de Kotlin (en iPhone
          // Flutter deslizaría cada pantalla desde la derecha, incluso al cambiar de pestaña).
          pageTransitionsTheme: const PageTransitionsTheme(
            builders: {
              TargetPlatform.android: _FadePageTransitionsBuilder(),
              TargetPlatform.iOS: _FadePageTransitionsBuilder(),
              TargetPlatform.macOS: _FadePageTransitionsBuilder(),
              TargetPlatform.windows: _FadePageTransitionsBuilder(),
              TargetPlatform.linux: _FadePageTransitionsBuilder(),
              TargetPlatform.fuchsia: _FadePageTransitionsBuilder(),
            },
          ),
        ),
        routerConfig: _router,
      ),
    );
  }
}

/// La pantalla nueva aparece con un fundido suave sobre la anterior.
class _FadePageTransitionsBuilder extends PageTransitionsBuilder {
  const _FadePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // Solo se anima la pantalla que entra: si la anterior también se desvaneciera, a mitad del
    // fundido se vería el fondo del Navigator entre las dos.
    return FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child);
  }
}

class _BootScreen extends StatelessWidget {
  const _BootScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.loginGradientTop,
      body: Center(child: CircularProgressIndicator(color: AppColors.brand)),
    );
  }
}
