import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:logix_optiflow/core/di/dependency_injection.dart';
import 'package:logix_optiflow/core/localization/app_text.dart';
import 'package:logix_optiflow/core/network/api_client.dart';
import 'package:logix_optiflow/features/auth/domain/user_role.dart';
import 'package:logix_optiflow/features/auth/presentation/session_view_model.dart';
import 'package:logix_optiflow/l10n/generated/app_localizations.dart';
import 'package:logix_optiflow/presentation/pages/auth/auth_screen.dart';

const evidenceDirectory = String.fromEnvironment('LOCALIZATION_EVIDENCE_DIR');

Future<void> captureAccess(
    WidgetTester tester, GlobalKey key, String name) async {
  if (evidenceDirectory.isEmpty) return;
  await tester.runAsync(() => precacheImage(
      const AssetImage('assets/images/img_logo.png'), key.currentContext!));
  await tester.pumpAndSettle();
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2);
    final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
    final folder = Directory(evidenceDirectory)..createSync(recursive: true);
    await File('${folder.path}/$name.png')
        .writeAsBytes(bytes!.buffer.asUint8List());
    image.dispose();
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await initializeDateFormatting('en_US');
    await initializeDateFormatting('es_419');
    if (evidenceDirectory.isNotEmpty) {
      for (final entry in {
        'Roboto': 'assets/fonts/inter.ttf',
        'Inter': 'assets/fonts/inter.ttf',
        'PlusJakartaSans': 'assets/fonts/plus_jakarta_sans.ttf',
        'Geist': 'assets/fonts/geist.ttf',
        'OpenSans': 'assets/fonts/open_sans.ttf',
        'Poppins': 'assets/fonts/poppins_medium.ttf',
        'MaterialIcons': 'fonts/MaterialIcons-Regular.otf',
      }.entries) {
        await (FontLoader(entry.key)..addFont(rootBundle.load(entry.value)))
            .load();
      }
    }
  });

  setUp(() async {
    AppText.useLocale('en_US');
    SharedPreferences.setMockInitialValues({});
    FlutterSecureStorage.setMockInitialValues({});
    await setupDependencies(
        client: MockClient((_) async => http.Response('[]', 200)));
  });

  tearDown(() => AppText.useLocale('en_US'));

  test('English is the default even when the device has another language',
      () async {
    final session = getIt<SessionViewModel>();
    await session.bootstrap();
    expect(session.state.settings.languageTag, 'en_US');
    expect(AppText.locale, const Locale('en', 'US'));
    expect(AppText.current.signIn, 'Sign in');
    expect(AppText.current.bookAppointment, 'Book appointment');
  });

  test('Latin American Spanish is restored after restarting and signing out',
      () async {
    var session = getIt<SessionViewModel>();
    await session.bootstrap();
    await session.setLanguage('es_419');
    await session.logout();
    await setupDependencies(
        client: MockClient((_) async => http.Response('[]', 200)));
    session = getIt<SessionViewModel>();
    await session.bootstrap();
    expect(session.state.settings.languageTag, 'es_419');
    expect(AppText.locale, const Locale('es', '419'));
    expect(AppText.current.signIn, 'Iniciar sesión');
    expect(AppText.current.bookAppointment, 'Reservar cita');
  });

  test('changing language preserves identity, role and Bearer token', () async {
    SharedPreferences.setMockInitialValues({
      'patient_id': 'staff-1',
      'user_role': 'TECHNICIAN',
      'patient_name': 'Maria',
      'session_optical_store_id': 'store-1',
    });
    FlutterSecureStorage.setMockInitialValues({'token': 'stored-token'});
    final session = getIt<SessionViewModel>();
    await session.bootstrap();
    final identity = session.session;
    await session.setLanguage('es_419');
    expect(session.session, same(identity));
    expect(session.session!.role, UserRole.technician);
    expect(session.session!.opticalStoreId, 'store-1');
    expect(getIt<ApiClient>().token, 'stored-token');
    expect(UserRole.technician.apiValue, 'TECHNICIAN');
    expect(UserRole.technician.localizedLabel, 'Técnico');
    expect(AppText.workOrderStatus('IN_WORKSHOP'), 'En taller');
    await session.setLanguage('en_US');
    expect(UserRole.technician.localizedLabel, 'Technician');
    expect(AppText.workOrderStatus('IN_WORKSHOP'), 'In the workshop');
  });

  test(
      'unsupported saved preferences use English and invalid changes are rejected',
      () async {
    SharedPreferences.setMockInitialValues({'settings_language': 'fr_FR'});
    final session = getIt<SessionViewModel>();
    await session.bootstrap();
    expect(session.state.settings.languageTag, 'en_US');
    await expectLater(session.setLanguage('fr_FR'), throwsArgumentError);
    expect(AppText.locale.languageCode, 'en');
  });

  test('dates use the selected locale and interpolated values are preserved',
      () {
    final date = DateTime(2026, 11, 29);
    expect(DateFormat.MMMM(AppText.localeName).format(date), 'November');
    expect(AppText.current.hello('María'), 'Hello, María');
    AppText.useLocale('es_419');
    expect(DateFormat.MMMM(AppText.localeName).format(date), 'noviembre');
    expect(AppText.current.hello('María'), 'Hola, María');
  });

  test('requests send the selected language without changing the API path',
      () async {
    final languages = <String?>[];
    final paths = <String>[];
    final client = ApiClient(client: MockClient((request) async {
      languages.add(request.headers['Accept-Language']);
      paths.add(request.url.path);
      return http.Response('[]', 200);
    }));
    await client.get('optical-stores');
    AppText.useLocale('es_419');
    await client.get('optical-stores');
    expect(languages, ['en-US', 'es-419']);
    expect(paths, ['/api/v1/optical-stores', '/api/v1/optical-stores']);
  });

  test('all ARB catalogs have the same keys and placeholder signatures', () {
    final files = ['en', 'es', 'es_419']
        .map((locale) =>
            jsonDecode(File('lib/l10n/app_$locale.arb').readAsStringSync())
                as Map<String, dynamic>)
        .toList();
    final expected =
        files.first.keys.where((key) => !key.startsWith('@')).toSet();
    for (final catalog in files.skip(1)) {
      expect(
          catalog.keys.where((key) => !key.startsWith('@')).toSet(), expected);
      for (final key in expected) {
        final placeholders = RegExp(r'\{(value\d+)\}');
        expect(
            placeholders
                .allMatches(catalog[key] as String)
                .map((m) => m[1])
                .toSet(),
            placeholders
                .allMatches(files.first[key] as String)
                .map((m) => m[1])
                .toSet(),
            reason: key);
      }
    }
  });

  testWidgets(
      'language selector updates the access screen without losing entered data',
      (tester) async {
    await tester.binding.setSurfaceSize(const Size(430, 1050));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final session = getIt<SessionViewModel>();
    await session.bootstrap();
    final screenKey = GlobalKey();
    await tester.pumpWidget(ListenableBuilder(
      listenable: session,
      builder: (context, _) => MaterialApp(
        locale: AppText.locale,
        supportedLocales: const [Locale('en', 'US'), Locale('es', '419')],
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: RepaintBoundary(key: screenKey, child: const AuthScreen()),
      ),
    ));
    await tester.pumpAndSettle();
    expect(find.text('Access OptiFlow'), findsOneWidget);
    await captureAccess(tester, screenKey, 'flutter-access-en');
    final fields = find.byType(TextField);
    await tester.enterText(fields.first, 'patient@example.test');
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Spanish (Latin America)').last);
    await tester.pumpAndSettle();
    expect(find.text('Accede a OptiFlow'), findsOneWidget);
    expect(find.text('patient@example.test'), findsOneWidget);
    expect(session.state.settings.languageTag, 'es_419');
    await captureAccess(tester, screenKey, 'flutter-access-es-419');
    expect(tester.takeException(), isNull);
  });
}
