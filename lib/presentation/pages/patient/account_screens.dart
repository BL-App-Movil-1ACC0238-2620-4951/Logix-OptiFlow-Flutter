import 'package:logix_optiflow/core/localization/app_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

import 'package:logix_optiflow/core/di/dependency_injection.dart';
import 'package:logix_optiflow/core/theme/app_colors.dart';
import 'package:logix_optiflow/core/theme/app_fonts.dart';
import 'package:logix_optiflow/features/searchbooking/presentation/edit_profile_view_model.dart';
import 'package:logix_optiflow/presentation/widgets/chrome.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _vm = getIt<EditProfileViewModel>();

  @override
  void initState() {
    super.initState();
    _vm.load();
    _vm.addListener(_onSaved);
  }

  void _onSaved() {
    if (!_vm.state.saved || !mounted) return;
    _vm.removeListener(_onSaved);
    showAppMessage(context, AppText.current.profileUpdated);
    context.pop();
  }

  @override
  void dispose() {
    _vm.removeListener(_onSaved);
    _vm.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    return ListenableBuilder(
      listenable: _vm,
      builder: (context, _) {
        final state = _vm.state;
        return PatientScaffold(
          tab: PatientTab.profile,
          topBar: LightTopBar(title: AppText.current.editProfile, onBack: () => context.pop()),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            children: state.loading
                ? [Text(AppText.current.loadingYourDetails, style: AppFonts.plusJakartaSans(fontSize: 14, color: AppColors.slate500))]
                : [
                    AppCard(
                      borderColor: AppColors.lavender,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _ProfileField(label: AppText.current.fullName, initial: state.name, hint: AppText.current.yourFirstAndLastName, onChanged: _vm.onName),
                          const SizedBox(height: 14),
                          _ProfileField(label: AppText.current.phone2, initial: state.phone, hint: '999 888 777', keyboard: TextInputType.phone, onChanged: _vm.onPhone),
                          const SizedBox(height: 14),
                          _ProfileField(
                            label: AppText.current.dateOfBirthOptional,
                            initial: state.birthDate,
                            hint: '24/05/1990',
                            keyboard: TextInputType.datetime,
                            formatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9/]'))],
                            onChanged: _vm.onBirthDate,
                          ),
                          const SizedBox(height: 14),
                           _FieldLabel(AppText.current.email),
                          const SizedBox(height: 6),
                          Text(state.email, style: AppFonts.plusJakartaSans(fontSize: 13, color: AppColors.slate500)),
                          Text(AppText.current.yourEmailIsYourSignInUsernameAnd, style: AppFonts.plusJakartaSans(fontSize: 11, color: AppColors.slate500)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    ErrorBanner(state.error),
                    const SizedBox(height: 10),
                    SolidButton(label: state.saving ? AppText.current.saving : AppText.current.saveChanges, height: 48, onPressed: _vm.save),
                  ],
          ),
        );
      },
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    return Text(text, style: AppFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.deepNavy));
  }
}

class _ProfileField extends StatelessWidget {
  const _ProfileField({required this.label, required this.initial, required this.hint, required this.onChanged, this.keyboard, this.formatters});
  final String label;
  final String initial;
  final String hint;
  final ValueChanged<String> onChanged;
  final TextInputType? keyboard;
  final List<TextInputFormatter>? formatters;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: AppColors.skyTint));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(label),
        const SizedBox(height: 6),
        TextFormField(
          initialValue: initial,
          onChanged: onChanged,
          keyboardType: keyboard,
          inputFormatters: formatters,
          cursorColor: AppColors.electric,
          style: AppFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.deepNavy),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w500, color: AppColors.slate500),
            isDense: true,
            filled: true,
            fillColor: AppColors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
            border: border,
            enabledBorder: border,
            focusedBorder: border.copyWith(borderSide: const BorderSide(color: AppColors.electric)),
          ),
        ),
      ],
    );
  }
}

/// Pantallas de texto de Configuración.
enum InfoTopic {
  privacy,
  help,
  terms;

  String get title => switch (this) {
        InfoTopic.privacy => AppText.current.privacyAndSecurity,
        InfoTopic.help => AppText.current.helpAndDocumentation,
        InfoTopic.terms => AppText.current.termsAndPrivacy,
      };

  static InfoTopic from(String? value) => values.firstWhere((t) => t.name == value?.toLowerCase(), orElse: () => help);
}

class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key, required this.topic, this.staff = false});
  final InfoTopic topic;
  /// El personal ve su propia ayuda y la pantalla sin la barra de pestañas del paciente, como en Kotlin.
  final bool staff;

  @override
  Widget build(BuildContext context) {
    AppText.watch(context);
    final sections = switch (topic) {
      InfoTopic.privacy => _privacy,
      InfoTopic.help => staff ? _staffHelp : _patientHelp,
      InfoTopic.terms => _terms,
    };
    final topBar = LightTopBar(title: topic.title, onBack: () => context.pop());
    final body = ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          for (final (title, lines) in sections)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: AppCard(
                borderColor: AppColors.lavender,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: AppFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.deepNavy)),
                    for (final line in lines) ...[
                      const SizedBox(height: 8),
                      Text(line, style: AppFonts.plusJakartaSans(fontSize: 13, color: AppColors.slate700, height: 19 / 13)),
                    ],
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          Text(AppText.current.optiflowVersion((appVersion).toString()), textAlign: TextAlign.center, style: AppFonts.plusJakartaSans(fontSize: 12, color: AppColors.slate300)),
        ],
    );
    if (staff) return StaffScaffold(tab: null, showBottomBar: false, topBar: topBar, body: body);
    return PatientScaffold(tab: PatientTab.profile, topBar: topBar, body: body);
  }
}

/// Versión que se muestra en Configuración y en las pantallas de información.
const appVersion = '1.1.0';

final _privacy = [
  (
    AppText.current.yourAccount,
    [
      AppText.current.yourPasswordIsStoredEncryptedNeitherTheOptiflow,
      AppText.current.yourSessionExpiresAfter24HoursYouWill,
      AppText.current.ifYouShareYourPhoneSignOutFrom,
    ],
  ),
  (
    AppText.current.yourHealthData,
    [
      AppText.current.onlyYouAndAuthorizedOpticalStoreStaffCan,
      AppText.current.noOtherPatientCanViewYourInformation,
    ],
  ),
  (
    AppText.current.phonePermissions,
    [
      AppText.current.locationToShowNearbyOpticalStoresOnThe,
      AppText.current.cameraForTheVirtualFrameTryOnImages,
      AppText.current.notificationsToTellYouAboutYourAppointmentsAnd,
    ],
  ),
  (AppText.current.payments, [AppText.current.cardAndYapePaymentsTakePlaceOnMercado]),
];

final _staffHelp = [
  (
    AppText.current.agenda,
    [
      AppText.current.inAppointmentsViewYourOpticalStoreSAppointments,
      AppText.current.useNewAppointmentToSelectAPatientAnd,
    ],
  ),
  (AppText.current.patients, [AppText.current.inPatientsSearchForAPatientAndOpen]),
  (AppText.current.quotationsAndSales, [AppText.current.inMoreQuotationsPrepareThePatientSQuotation]),
  (AppText.current.inventory, [AppText.current.inInventoryViewYourOpticalStoreSCatalog]),
  (AppText.current.openingHours, [AppText.current.theAdministratorOpensTimeSlotsInMoreOpening]),
  (AppText.current.yourAccess, [AppText.current.theMenuDependsOnYourRoleIfAn]),
];

final _patientHelp = [
  (AppText.current.howDoIBookAnAppointment, [AppText.current.inAppointmentsTapBookAppointmentChooseTheOptical]),
  (AppText.current.howDoICancelOrRescheduleAnAppointment, [AppText.current.inAppointmentsOpenTheAppointmentAndTapCancel]),
  (AppText.current.whereCanIFindMyPrescription, [AppText.current.inMyProfileMyPrescriptionsTheOptometristRecords]),
  (AppText.current.howDoIKnowWhenMyGlassesAre, [AppText.current.inOrdersTrackYourOrderThroughTheWorkshop]),
  (AppText.current.howDoIPay, [AppText.current.inMyProfileMyPurchasesTapPayBy]),
  (AppText.current.whatAreOptiflowPoints, [AppText.current.youReceive100PointsOnYourBirthdayYour]),
  (AppText.current.howDoIChangeMyDetails, [AppText.current.inMyProfileTapEditProfileToChange]),
  (AppText.current.needMoreHelp, [AppText.current.visitYourOpticalStoreAndTheStaffWill]),
];

/// Términos de Servicio y Política de Privacidad; también se abren desde el registro.
List<(String, List<String>)> get _terms => [
  (
    AppText.current.termsAcceptanceTitle,
    [
      AppText.current.termsAcceptance1,
      AppText.current.termsAcceptance2,
    ],
  ),
  (
    AppText.current.termsServiceTitle,
    [
      AppText.current.termsService1,
      AppText.current.termsService2,
      AppText.current.termsService3,
    ],
  ),
  (
    AppText.current.termsAccountTitle,
    [
      AppText.current.termsAccount1,
      AppText.current.termsAccount2,
      AppText.current.termsAccount3,
    ],
  ),
  (
    AppText.current.termsOrdersTitle,
    [
      AppText.current.termsOrders1,
      AppText.current.termsOrders2,
      AppText.current.termsOrders3,
      AppText.current.termsOrders4,
    ],
  ),
  (
    AppText.current.privacyDataTitle,
    [
      AppText.current.privacyData1,
      AppText.current.privacyData2,
      AppText.current.privacyData3,
    ],
  ),
  (
    AppText.current.privacyUseTitle,
    [
      AppText.current.privacyUse1,
      AppText.current.privacyUse2,
      AppText.current.privacyUse3,
      AppText.current.privacyUse4,
    ],
  ),
  (
    AppText.current.privacyRightsTitle,
    [
      AppText.current.privacyRights1,
      AppText.current.privacyRights2,
      AppText.current.privacyRights3,
    ],
  ),
  (
    AppText.current.termsChangesTitle,
    [
      AppText.current.termsChanges1,
    ],
  ),
];
