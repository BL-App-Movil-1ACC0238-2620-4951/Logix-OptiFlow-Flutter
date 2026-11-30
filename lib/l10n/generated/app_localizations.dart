import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('es', '419')
  ];

  /// No description provided for @fromOptiflow.
  ///
  /// In en, this message translates to:
  /// **' from OptiFlow.'**
  String get fromOptiflow;

  /// No description provided for @andThe.
  ///
  /// In en, this message translates to:
  /// **' and the '**
  String get andThe;

  /// No description provided for @hAvg.
  ///
  /// In en, this message translates to:
  /// **' · {value1} h avg.'**
  String hAvg(String value1);

  /// No description provided for @value100OnYourBirthday.
  ///
  /// In en, this message translates to:
  /// **'+100 on your\nbirthday'**
  String get value100OnYourBirthday;

  /// No description provided for @value0ToEnterThemLater.
  ///
  /// In en, this message translates to:
  /// **'0 to enter them later'**
  String get value0ToEnterThemLater;

  /// No description provided for @value1AlertNeedsAttention.
  ///
  /// In en, this message translates to:
  /// **'1 alert needs attention'**
  String get value1AlertNeedsAttention;

  /// No description provided for @value1OrderIsWaitingForPickup.
  ///
  /// In en, this message translates to:
  /// **'1 order is waiting for pickup.'**
  String get value1OrderIsWaitingForPickup;

  /// No description provided for @value1PrescriptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'1 prescription available'**
  String get value1PrescriptionAvailable;

  /// No description provided for @value5ByDefault.
  ///
  /// In en, this message translates to:
  /// **'5 by default'**
  String get value5ByDefault;

  /// No description provided for @every20MinutesLook6MetersAwayFor.
  ///
  /// In en, this message translates to:
  /// **': every 20 minutes,\nlook 6 meters away for 20 seconds.'**
  String get every20MinutesLook6MetersAwayFor;

  /// No description provided for @bookingSingleStep.
  ///
  /// In en, this message translates to:
  /// **'BOOKING · SINGLE STEP'**
  String get bookingSingleStep;

  /// No description provided for @openThisAppointmentSClinicalRecordWithThe.
  ///
  /// In en, this message translates to:
  /// **'Open this appointment\'s clinical record with the findings from the consultation.'**
  String get openThisAppointmentSClinicalRecordWithThe;

  /// No description provided for @openingMercadoPago.
  ///
  /// In en, this message translates to:
  /// **'Opening Mercado Pago…'**
  String get openingMercadoPago;

  /// No description provided for @opening.
  ///
  /// In en, this message translates to:
  /// **'Opening...'**
  String get opening;

  /// No description provided for @openTimeSlots.
  ///
  /// In en, this message translates to:
  /// **'Open time slots'**
  String get openTimeSlots;

  /// No description provided for @openTimeSlotsForBooking.
  ///
  /// In en, this message translates to:
  /// **'Open time slots for booking'**
  String get openTimeSlotsForBooking;

  /// No description provided for @accessOptiflow.
  ///
  /// In en, this message translates to:
  /// **'Access OptiFlow'**
  String get accessOptiflow;

  /// No description provided for @quickAccess.
  ///
  /// In en, this message translates to:
  /// **'Quick access'**
  String get quickAccess;

  /// No description provided for @frequentActions.
  ///
  /// In en, this message translates to:
  /// **'Frequent actions'**
  String get frequentActions;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get quickActions;

  /// No description provided for @acceptTheTermsOfServiceToContinue.
  ///
  /// In en, this message translates to:
  /// **'Accept the Terms of Service to continue.'**
  String get acceptTheTermsOfServiceToContinue;

  /// No description provided for @iAcceptThe.
  ///
  /// In en, this message translates to:
  /// **'I accept the '**
  String get iAcceptThe;

  /// No description provided for @enableLocationToFindNearbyOpticalStores.
  ///
  /// In en, this message translates to:
  /// **'Enable location to find nearby optical stores.'**
  String get enableLocationToFindNearbyOpticalStores;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @current.
  ///
  /// In en, this message translates to:
  /// **'Current: {value1}'**
  String current(String value1);

  /// No description provided for @refreshAppointments.
  ///
  /// In en, this message translates to:
  /// **'Refresh appointments'**
  String get refreshAppointments;

  /// No description provided for @refreshPaymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Refresh payment status'**
  String get refreshPaymentStatus;

  /// No description provided for @refreshAvailability.
  ///
  /// In en, this message translates to:
  /// **'Refresh availability'**
  String get refreshAvailability;

  /// No description provided for @visitYourOpticalStoreAndTheStaffWill.
  ///
  /// In en, this message translates to:
  /// **'Visit your optical store and the staff will help you.'**
  String get visitYourOpticalStoreAndTheStaffWill;

  /// No description provided for @addition.
  ///
  /// In en, this message translates to:
  /// **'Addition'**
  String get addition;

  /// No description provided for @additionNear.
  ///
  /// In en, this message translates to:
  /// **'Addition (near)'**
  String get additionNear;

  /// No description provided for @addition2.
  ///
  /// In en, this message translates to:
  /// **'Addition +{value1}'**
  String addition2(String value1);

  /// No description provided for @administrator.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get administrator;

  /// No description provided for @agenda.
  ///
  /// In en, this message translates to:
  /// **'Agenda'**
  String get agenda;

  /// No description provided for @booking.
  ///
  /// In en, this message translates to:
  /// **'Booking...'**
  String get booking;

  /// No description provided for @addStaffMember.
  ///
  /// In en, this message translates to:
  /// **'Add staff member'**
  String get addStaffMember;

  /// No description provided for @adjustment.
  ///
  /// In en, this message translates to:
  /// **'Adjustment'**
  String get adjustment;

  /// No description provided for @allergies.
  ///
  /// In en, this message translates to:
  /// **'Allergies'**
  String get allergies;

  /// No description provided for @alerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get alerts;

  /// No description provided for @accountsRolesAndAccess.
  ///
  /// In en, this message translates to:
  /// **'Accounts, roles and access'**
  String get accountsRolesAndAccess;

  /// No description provided for @medicalHistory.
  ///
  /// In en, this message translates to:
  /// **'Medical history'**
  String get medicalHistory;

  /// No description provided for @medicalHistory2.
  ///
  /// In en, this message translates to:
  /// **'Medical history'**
  String get medicalHistory2;

  /// No description provided for @familyEyeHistory.
  ///
  /// In en, this message translates to:
  /// **'Family eye history'**
  String get familyEyeHistory;

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @antiReflectiveBlueLightFilter.
  ///
  /// In en, this message translates to:
  /// **'Anti-reflective, blue light filter'**
  String get antiReflectiveBlueLightFilter;

  /// No description provided for @itWillAppearHereAfterYourEyeExamination.
  ///
  /// In en, this message translates to:
  /// **'It will appear here after your eye examination at the optical store.'**
  String get itWillAppearHereAfterYourEyeExamination;

  /// No description provided for @followTheRule.
  ///
  /// In en, this message translates to:
  /// **'Follow the rule '**
  String get followTheRule;

  /// No description provided for @application.
  ///
  /// In en, this message translates to:
  /// **'Application'**
  String get application;

  /// No description provided for @applyDiscount.
  ///
  /// In en, this message translates to:
  /// **'Apply discount'**
  String get applyDiscount;

  /// No description provided for @approved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approved;

  /// No description provided for @approve.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approve;

  /// No description provided for @pointAtTheFrameSCode.
  ///
  /// In en, this message translates to:
  /// **'Point at the frame\'s code'**
  String get pointAtTheFrameSCode;

  /// No description provided for @trackYourNextPairOfGlassesHere.
  ///
  /// In en, this message translates to:
  /// **'Track your next pair of glasses here.'**
  String get trackYourNextPairOfGlassesHere;

  /// No description provided for @featuredFrames.
  ///
  /// In en, this message translates to:
  /// **'Featured Frames'**
  String get featuredFrames;

  /// No description provided for @salesAdvisor.
  ///
  /// In en, this message translates to:
  /// **'Sales advisor'**
  String get salesAdvisor;

  /// No description provided for @consultations.
  ///
  /// In en, this message translates to:
  /// **'Consultations'**
  String get consultations;

  /// No description provided for @clinicalCare.
  ///
  /// In en, this message translates to:
  /// **'Clinical care'**
  String get clinicalCare;

  /// No description provided for @consultationInProgress.
  ///
  /// In en, this message translates to:
  /// **'Consultation in progress'**
  String get consultationInProgress;

  /// No description provided for @consultationCompleted.
  ///
  /// In en, this message translates to:
  /// **'Consultation completed'**
  String get consultationCompleted;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @delayed.
  ///
  /// In en, this message translates to:
  /// **'Delayed'**
  String get delayed;

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @helpAndDocumentation.
  ///
  /// In en, this message translates to:
  /// **'Help and documentation'**
  String get helpAndDocumentation;

  /// No description provided for @helpAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Help and support'**
  String get helpAndSupport;

  /// No description provided for @noPrescriptionsHaveBeenRecordedYet.
  ///
  /// In en, this message translates to:
  /// **'No prescriptions have been recorded yet.'**
  String get noPrescriptionsHaveBeenRecordedYet;

  /// No description provided for @youHaveNoRecordedConsultationsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no recorded consultations yet.'**
  String get youHaveNoRecordedConsultationsYet;

  /// No description provided for @youHaveNoPastAppointmentsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no past appointments yet.'**
  String get youHaveNoPastAppointmentsYet;

  /// No description provided for @youHaveNoPurchasesYet.
  ///
  /// In en, this message translates to:
  /// **'You have no purchases yet'**
  String get youHaveNoPurchasesYet;

  /// No description provided for @youHaveNoFavoriteFramesYetTapThe.
  ///
  /// In en, this message translates to:
  /// **'You have no favorite frames yet. Tap the heart on a frame to save it.'**
  String get youHaveNoFavoriteFramesYetTapThe;

  /// No description provided for @youHaveNoPrescriptionsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no prescriptions yet'**
  String get youHaveNoPrescriptionsYet;

  /// No description provided for @youHaveNoRecordedPrescriptionYet.
  ///
  /// In en, this message translates to:
  /// **'You have no recorded prescription yet.'**
  String get youHaveNoRecordedPrescriptionYet;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// No description provided for @receipt.
  ///
  /// In en, this message translates to:
  /// **'Receipt'**
  String get receipt;

  /// No description provided for @receipt2.
  ///
  /// In en, this message translates to:
  /// **'Receipt {value1}'**
  String receipt2(String value1);

  /// No description provided for @draft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get draft;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @searchByFrame.
  ///
  /// In en, this message translates to:
  /// **'Search by frame'**
  String get searchByFrame;

  /// No description provided for @lookingForYourFace.
  ///
  /// In en, this message translates to:
  /// **'Looking for your face…'**
  String get lookingForYourFace;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchFramesAddressStyle.
  ///
  /// In en, this message translates to:
  /// **'Search frames, address, style...'**
  String get searchFramesAddressStyle;

  /// No description provided for @searchFramesStyle.
  ///
  /// In en, this message translates to:
  /// **'Search frames, style...'**
  String get searchFramesStyle;

  /// No description provided for @searchModelSkuOrColor.
  ///
  /// In en, this message translates to:
  /// **'Search model, SKU or color'**
  String get searchModelSkuOrColor;

  /// No description provided for @searchByNameEmailOrPhone.
  ///
  /// In en, this message translates to:
  /// **'Search by name, email or phone'**
  String get searchByNameEmailOrPhone;

  /// No description provided for @appointmentRescheduled.
  ///
  /// In en, this message translates to:
  /// **'APPOINTMENT RESCHEDULED'**
  String get appointmentRescheduled;

  /// No description provided for @stockControl.
  ///
  /// In en, this message translates to:
  /// **'STOCK CONTROL · {value1}'**
  String stockControl(String value1);

  /// No description provided for @rateYourVisit.
  ///
  /// In en, this message translates to:
  /// **'Rate your visit'**
  String get rateYourVisit;

  /// No description provided for @changeDates.
  ///
  /// In en, this message translates to:
  /// **'Change dates'**
  String get changeDates;

  /// No description provided for @changePrice.
  ///
  /// In en, this message translates to:
  /// **'Change price'**
  String get changePrice;

  /// No description provided for @changeRole.
  ///
  /// In en, this message translates to:
  /// **'Change role'**
  String get changeRole;

  /// No description provided for @camilaPazMorales.
  ///
  /// In en, this message translates to:
  /// **'Camila Paz Morales'**
  String get camilaPazMorales;

  /// No description provided for @canceled.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled;

  /// No description provided for @canceling.
  ///
  /// In en, this message translates to:
  /// **'Canceling...'**
  String get canceling;

  /// No description provided for @canceling2.
  ///
  /// In en, this message translates to:
  /// **'Canceling…'**
  String get canceling2;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancelAppointment.
  ///
  /// In en, this message translates to:
  /// **'Cancel appointment'**
  String get cancelAppointment;

  /// No description provided for @keyFeatures.
  ///
  /// In en, this message translates to:
  /// **'Key features'**
  String get keyFeatures;

  /// No description provided for @loadingAvailableTimes.
  ///
  /// In en, this message translates to:
  /// **'Loading available times...'**
  String get loadingAvailableTimes;

  /// No description provided for @loadingTheAgenda.
  ///
  /// In en, this message translates to:
  /// **'Loading the agenda...'**
  String get loadingTheAgenda;

  /// No description provided for @loadingAppointmentDetails.
  ///
  /// In en, this message translates to:
  /// **'Loading appointment details...'**
  String get loadingAppointmentDetails;

  /// No description provided for @loadingFrames.
  ///
  /// In en, this message translates to:
  /// **'Loading frames...'**
  String get loadingFrames;

  /// No description provided for @loadingPatients.
  ///
  /// In en, this message translates to:
  /// **'Loading patients...'**
  String get loadingPatients;

  /// No description provided for @loadingPrescription.
  ///
  /// In en, this message translates to:
  /// **'Loading prescription...'**
  String get loadingPrescription;

  /// No description provided for @loadingYourPurchases.
  ///
  /// In en, this message translates to:
  /// **'Loading your purchases...'**
  String get loadingYourPurchases;

  /// No description provided for @loadingYourDetails.
  ///
  /// In en, this message translates to:
  /// **'Loading your details...'**
  String get loadingYourDetails;

  /// No description provided for @loadingYourPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'Loading your prescriptions...'**
  String get loadingYourPrescriptions;

  /// No description provided for @loadingOpticalStores.
  ///
  /// In en, this message translates to:
  /// **'Loading optical stores...'**
  String get loadingOpticalStores;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @catalogAndStock.
  ///
  /// In en, this message translates to:
  /// **'Catalog and stock'**
  String get catalogAndStock;

  /// No description provided for @catalog.
  ///
  /// In en, this message translates to:
  /// **'Catalog · {value1} {value2}'**
  String catalog(String value1, String value2);

  /// No description provided for @catalogAgendaAndPatients.
  ///
  /// In en, this message translates to:
  /// **'Catalog, agenda and patients'**
  String get catalogAgendaAndPatients;

  /// No description provided for @closing.
  ///
  /// In en, this message translates to:
  /// **'Closing...'**
  String get closing;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @closeSaleAndIssueReceipt.
  ///
  /// In en, this message translates to:
  /// **'Close sale and issue receipt'**
  String get closeSaleAndIssueReceipt;

  /// No description provided for @cylinder.
  ///
  /// In en, this message translates to:
  /// **'Cylinder'**
  String get cylinder;

  /// No description provided for @appointmentBooked.
  ///
  /// In en, this message translates to:
  /// **'Appointment booked.'**
  String get appointmentBooked;

  /// No description provided for @appointmentCanceled.
  ///
  /// In en, this message translates to:
  /// **'Appointment canceled'**
  String get appointmentCanceled;

  /// No description provided for @appointmentCanceled2.
  ///
  /// In en, this message translates to:
  /// **'Appointment canceled.'**
  String get appointmentCanceled2;

  /// No description provided for @appointmentRescheduled2.
  ///
  /// In en, this message translates to:
  /// **'Appointment rescheduled'**
  String get appointmentRescheduled2;

  /// No description provided for @appointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get appointments;

  /// No description provided for @todaySAppointments.
  ///
  /// In en, this message translates to:
  /// **'Today\'s appointments'**
  String get todaySAppointments;

  /// No description provided for @appointmentsAndAgenda.
  ///
  /// In en, this message translates to:
  /// **'Appointments and agenda'**
  String get appointmentsAndAgenda;

  /// No description provided for @appointmentsOrdersAndReminders.
  ///
  /// In en, this message translates to:
  /// **'Appointments, orders and reminders'**
  String get appointmentsOrdersAndReminders;

  /// No description provided for @collectInCash.
  ///
  /// In en, this message translates to:
  /// **'Collect {value1} in cash'**
  String collectInCash(String value1);

  /// No description provided for @color.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @commentOptional.
  ///
  /// In en, this message translates to:
  /// **'Comment (optional)'**
  String get commentOptional;

  /// No description provided for @fullAcetate.
  ///
  /// In en, this message translates to:
  /// **'Full acetate'**
  String get fullAcetate;

  /// No description provided for @completed2.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed2;

  /// No description provided for @completeRescheduling.
  ///
  /// In en, this message translates to:
  /// **'Complete rescheduling'**
  String get completeRescheduling;

  /// No description provided for @purchaseWithoutReceipt.
  ///
  /// In en, this message translates to:
  /// **'Purchase without receipt'**
  String get purchaseWithoutReceipt;

  /// No description provided for @useNewAppointmentToSelectAPatientAnd.
  ///
  /// In en, this message translates to:
  /// **'Use New appointment to select a patient and an available slot. The agenda moves to the booked date.'**
  String get useNewAppointmentToSelectAPatientAnd;

  /// No description provided for @withACurrentClinicalRecord.
  ///
  /// In en, this message translates to:
  /// **'With a current clinical record'**
  String get withACurrentClinicalRecord;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @settingsAndPermissions.
  ///
  /// In en, this message translates to:
  /// **'Settings and permissions'**
  String get settingsAndPermissions;

  /// No description provided for @confirmYourBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm your booking'**
  String get confirmYourBooking;

  /// No description provided for @confirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed;

  /// No description provided for @confirmed2.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get confirmed2;

  /// No description provided for @confirmAppointment.
  ///
  /// In en, this message translates to:
  /// **'Confirm appointment'**
  String get confirmAppointment;

  /// No description provided for @confirmRescheduling.
  ///
  /// In en, this message translates to:
  /// **'Confirm rescheduling'**
  String get confirmRescheduling;

  /// No description provided for @confirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm booking'**
  String get confirmBooking;

  /// No description provided for @checkAvailabilityAtYourOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Check availability at your optical store'**
  String get checkAvailabilityAtYourOpticalStore;

  /// No description provided for @checkingAvailability.
  ///
  /// In en, this message translates to:
  /// **'Checking availability…'**
  String get checkingAvailability;

  /// No description provided for @checkingStock.
  ///
  /// In en, this message translates to:
  /// **'Checking stock...'**
  String get checkingStock;

  /// No description provided for @checking.
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get checking;

  /// No description provided for @contactEmailOrPhoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Contact (email or phone, optional)'**
  String get contactEmailOrPhoneOptional;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @temporaryPasswordMin8.
  ///
  /// In en, this message translates to:
  /// **'Temporary password (min. 8)'**
  String get temporaryPasswordMin8;

  /// No description provided for @followUpsAndMedicalHistory.
  ///
  /// In en, this message translates to:
  /// **'Follow-ups and medical history'**
  String get followUpsAndMedicalHistory;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @incorrectEmailOrPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password.'**
  String get incorrectEmailOrPassword;

  /// No description provided for @quotations.
  ///
  /// In en, this message translates to:
  /// **'Quotations'**
  String get quotations;

  /// No description provided for @approvedQuotations.
  ///
  /// In en, this message translates to:
  /// **'Approved quotations'**
  String get approvedQuotations;

  /// No description provided for @quotationsAndSales.
  ///
  /// In en, this message translates to:
  /// **'Quotations and sales'**
  String get quotationsAndSales;

  /// No description provided for @quotation.
  ///
  /// In en, this message translates to:
  /// **'Quotation'**
  String get quotation;

  /// No description provided for @createQuotation.
  ///
  /// In en, this message translates to:
  /// **'Create quotation'**
  String get createQuotation;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @whenYouBuyGlassesAtAnOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'When you buy glasses at an optical store, your receipt will appear here.'**
  String get whenYouBuyGlassesAtAnOpticalStore;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @tellUsMoreOptional.
  ///
  /// In en, this message translates to:
  /// **'Tell us more (optional)'**
  String get tellUsMoreOptional;

  /// No description provided for @cameraForTheVirtualFrameTryOnImages.
  ///
  /// In en, this message translates to:
  /// **'Camera: for the virtual frame try-on. Images are processed on your phone and are not sent to any server.'**
  String get cameraForTheVirtualFrameTryOnImages;

  /// No description provided for @availableToday.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE TODAY'**
  String get availableToday;

  /// No description provided for @appointmentDetails.
  ///
  /// In en, this message translates to:
  /// **'Appointment details'**
  String get appointmentDetails;

  /// No description provided for @right.
  ///
  /// In en, this message translates to:
  /// **'Right'**
  String get right;

  /// No description provided for @deactivate.
  ///
  /// In en, this message translates to:
  /// **'Deactivate'**
  String get deactivate;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @discount2.
  ///
  /// In en, this message translates to:
  /// **'Discount ({value1})'**
  String discount2(String value1);

  /// No description provided for @discountOrPromotion.
  ///
  /// In en, this message translates to:
  /// **'Discount or promotion'**
  String get discountOrPromotion;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @appointmentDetails2.
  ///
  /// In en, this message translates to:
  /// **'Appointment details'**
  String get appointmentDetails2;

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product details'**
  String get productDetails;

  /// No description provided for @detailsAndStockManagement.
  ///
  /// In en, this message translates to:
  /// **'Details and stock management'**
  String get detailsAndStockManagement;

  /// No description provided for @frameDetails.
  ///
  /// In en, this message translates to:
  /// **'Frame details'**
  String get frameDetails;

  /// No description provided for @diabetesHighBloodPressure.
  ///
  /// In en, this message translates to:
  /// **'Diabetes, high blood pressure'**
  String get diabetesHighBloodPressure;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @availableAt1OpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Available at 1 optical store'**
  String get availableAt1OpticalStore;

  /// No description provided for @availableAtOpticalStores.
  ///
  /// In en, this message translates to:
  /// **'Available at {value1} optical stores'**
  String availableAtOpticalStores(String value1);

  /// No description provided for @availableForTryOnAndImmediateBooking.
  ///
  /// In en, this message translates to:
  /// **'Available for try-on and immediate booking'**
  String get availableForTryOnAndImmediateBooking;

  /// No description provided for @available2.
  ///
  /// In en, this message translates to:
  /// **'Available {value1}{value2}'**
  String available2(String value1, String value2);

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @approximateDurationMin.
  ///
  /// In en, this message translates to:
  /// **'Approximate duration: {value1} min'**
  String approximateDurationMin(String value1);

  /// No description provided for @timeSlotDuration.
  ///
  /// In en, this message translates to:
  /// **'Time slot duration'**
  String get timeSlotDuration;

  /// No description provided for @durationAccordingToTheSchedule.
  ///
  /// In en, this message translates to:
  /// **'Duration according to the schedule'**
  String get durationAccordingToTheSchedule;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @cash.
  ///
  /// In en, this message translates to:
  /// **'Cash'**
  String get cash;

  /// No description provided for @eGTheLaboratoryIsOutOfThe.
  ///
  /// In en, this message translates to:
  /// **'E.g. The laboratory is out of the material'**
  String get eGTheLaboratoryIsOutOfThe;

  /// No description provided for @eGThePatientWillThinkAboutIt.
  ///
  /// In en, this message translates to:
  /// **'E.g. The patient will think about it'**
  String get eGThePatientWillThinkAboutIt;

  /// No description provided for @eGRayBanWayfarer.
  ///
  /// In en, this message translates to:
  /// **'E.g. Ray-Ban Wayfarer'**
  String get eGRayBanWayfarer;

  /// No description provided for @axis.
  ///
  /// In en, this message translates to:
  /// **'Axis'**
  String get axis;

  /// No description provided for @axis2.
  ///
  /// In en, this message translates to:
  /// **'Axis {value1}°'**
  String axis2(String value1);

  /// No description provided for @theDniMustContain8Digits.
  ///
  /// In en, this message translates to:
  /// **'The DNI must contain 8 digits.'**
  String get theDniMustContain8Digits;

  /// No description provided for @theAdministratorOpensTimeSlotsInMoreOpening.
  ///
  /// In en, this message translates to:
  /// **'The administrator opens time slots in More → Opening hours. Appointments cannot be booked without available slots.'**
  String get theAdministratorOpensTimeSlotsInMoreOpening;

  /// No description provided for @yourOpticalStoreSAdministratorManagesYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your optical store\'s administrator manages your account and permissions.'**
  String get yourOpticalStoreSAdministratorManagesYourAccount;

  /// No description provided for @yourEmailIsYourSignInUsernameAnd.
  ///
  /// In en, this message translates to:
  /// **'Your email is your sign-in username and cannot be changed.'**
  String get yourEmailIsYourSignInUsernameAnd;

  /// No description provided for @theDiscountMustBeGreaterThanZeroAnd.
  ///
  /// In en, this message translates to:
  /// **'The discount must be greater than zero and cannot exceed the subtotal.'**
  String get theDiscountMustBeGreaterThanZeroAnd;

  /// No description provided for @thisTimeSlotIsNoLongerAvailableChoose.
  ///
  /// In en, this message translates to:
  /// **'This time slot is no longer available. Choose another one.'**
  String get thisTimeSlotIsNoLongerAvailableChoose;

  /// No description provided for @theReasonCanContainUpTo255Characters.
  ///
  /// In en, this message translates to:
  /// **'The reason can contain up to 255 characters.'**
  String get theReasonCanContainUpTo255Characters;

  /// No description provided for @thePatientAcceptedTheQuotationTheSaleCan.
  ///
  /// In en, this message translates to:
  /// **'The patient accepted the quotation. The sale can now be recorded.'**
  String get thePatientAcceptedTheQuotationTheSaleCan;

  /// No description provided for @thePatientHasNoAppointmentToday.
  ///
  /// In en, this message translates to:
  /// **'The patient has no appointment today'**
  String get thePatientHasNoAppointmentToday;

  /// No description provided for @thePatientHasNoWorkOrders.
  ///
  /// In en, this message translates to:
  /// **'The patient has no work orders.'**
  String get thePatientHasNoWorkOrders;

  /// No description provided for @thePatientCanSignInWithTheirEmail.
  ///
  /// In en, this message translates to:
  /// **'The patient can sign in with their email and DNI as their password.'**
  String get thePatientCanSignInWithTheirEmail;

  /// No description provided for @thePatientHasNoPrescriptionYetCompleteThe.
  ///
  /// In en, this message translates to:
  /// **'The patient has no prescription yet. Complete the clinical consultation first.'**
  String get thePatientHasNoPrescriptionYetCompleteThe;

  /// No description provided for @theServerHasNotConfirmedTheClosureYet.
  ///
  /// In en, this message translates to:
  /// **'The server has not confirmed the closure yet.'**
  String get theServerHasNotConfirmedTheClosureYet;

  /// No description provided for @theServerHasNotConfirmedThePaymentYet.
  ///
  /// In en, this message translates to:
  /// **'The server has not confirmed the payment yet. Refresh its status before continuing.'**
  String get theServerHasNotConfirmedThePaymentYet;

  /// No description provided for @theServerReturnedAnInvalidResponse.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid response.'**
  String get theServerReturnedAnInvalidResponse;

  /// No description provided for @thisStockDoesNotBelongToYourOptical.
  ///
  /// In en, this message translates to:
  /// **'This stock does not belong to your optical store.'**
  String get thisStockDoesNotBelongToYourOptical;

  /// No description provided for @theReceivedStockBelongsToAnotherOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'The received stock belongs to another optical store.'**
  String get theReceivedStockBelongsToAnotherOpticalStore;

  /// No description provided for @theTotalIsNotValidForACash.
  ///
  /// In en, this message translates to:
  /// **'The total is not valid for a cash payment.'**
  String get theTotalIsNotValidForACash;

  /// No description provided for @theLastCardOrYapePaymentWasDeclined.
  ///
  /// In en, this message translates to:
  /// **'The last card or Yape payment was declined.'**
  String get theLastCardOrYapePaymentWasDeclined;

  /// No description provided for @choosePatient.
  ///
  /// In en, this message translates to:
  /// **'Choose patient'**
  String get choosePatient;

  /// No description provided for @chooseAtLeastOneFrameLensOrTreatment.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one frame, lens or treatment.'**
  String get chooseAtLeastOneFrameLensOrTreatment;

  /// No description provided for @chooseAPatientToViewTheirSales.
  ///
  /// In en, this message translates to:
  /// **'Choose a patient to view their sales.'**
  String get chooseAPatientToViewTheirSales;

  /// No description provided for @chooseHowYouWillUseThePlatformTo.
  ///
  /// In en, this message translates to:
  /// **'Choose how you will use the platform to prepare your workspace.'**
  String get chooseHowYouWillUseThePlatformTo;

  /// No description provided for @choose1To5Stars.
  ///
  /// In en, this message translates to:
  /// **'Choose 1 to 5 stars'**
  String get choose1To5Stars;

  /// No description provided for @chooseTheSupplierForTheseUnits.
  ///
  /// In en, this message translates to:
  /// **'Choose the supplier for these units.'**
  String get chooseTheSupplierForTheseUnits;

  /// No description provided for @chooseTodaySAppointmentToStartTheConsultation.
  ///
  /// In en, this message translates to:
  /// **'Choose today\'s appointment to start the consultation.'**
  String get chooseTodaySAppointmentToStartTheConsultation;

  /// No description provided for @chooseTheFrameAndSupplier.
  ///
  /// In en, this message translates to:
  /// **'Choose the frame and supplier.'**
  String get chooseTheFrameAndSupplier;

  /// No description provided for @chooseTheOpticalStoreAndTimeThatWork.
  ///
  /// In en, this message translates to:
  /// **'Choose the optical store and time that work best for you.'**
  String get chooseTheOpticalStoreAndTimeThatWork;

  /// No description provided for @chooseAFrameAndSupplierAQuantityFrom.
  ///
  /// In en, this message translates to:
  /// **'Choose a frame and supplier, a quantity from 1 to 1000, and a minimum of zero or more.'**
  String get chooseAFrameAndSupplierAQuantityFrom;

  /// No description provided for @chooseAModelAndDiscoverWhereItIs.
  ///
  /// In en, this message translates to:
  /// **'Choose a model and discover where it is available.'**
  String get chooseAModelAndDiscoverWhereItIs;

  /// No description provided for @chooseARegisteredPatientAndAnAvailableTime.
  ///
  /// In en, this message translates to:
  /// **'Choose a registered patient and an available time slot.'**
  String get chooseARegisteredPatientAndAnAvailableTime;

  /// No description provided for @chooseADate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get chooseADate;

  /// No description provided for @chooseAFrame.
  ///
  /// In en, this message translates to:
  /// **'Choose a frame'**
  String get chooseAFrame;

  /// No description provided for @chooseAnOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Choose an optical store'**
  String get chooseAnOpticalStore;

  /// No description provided for @issuedOn.
  ///
  /// In en, this message translates to:
  /// **'Issued on {value1}'**
  String issuedOn(String value1);

  /// No description provided for @inAppointmentsViewYourOpticalStoreSAppointments.
  ///
  /// In en, this message translates to:
  /// **'In Appointments, view your optical store\'s appointments by day. Tap a weekday to change the date and use the arrows to move between weeks.'**
  String get inAppointmentsViewYourOpticalStoreSAppointments;

  /// No description provided for @inAppointmentsOpenTheAppointmentAndTapCancel.
  ///
  /// In en, this message translates to:
  /// **'In Appointments, open the appointment and tap Cancel appointment or Reschedule appointment.'**
  String get inAppointmentsOpenTheAppointmentAndTapCancel;

  /// No description provided for @inAppointmentsTapBookAppointmentChooseTheOptical.
  ///
  /// In en, this message translates to:
  /// **'In Appointments, tap Book appointment. Choose the optical store, date and time, then confirm. You can also start from an optical store in Search.'**
  String get inAppointmentsTapBookAppointmentChooseTheOptical;

  /// No description provided for @inInventoryViewYourOpticalStoreSCatalog.
  ///
  /// In en, this message translates to:
  /// **'In Inventory, view your optical store\'s catalog and stock. Use Scan to find a frame by its code.'**
  String get inInventoryViewYourOpticalStoreSCatalog;

  /// No description provided for @inMyProfileMyPurchasesTapPayBy.
  ///
  /// In en, this message translates to:
  /// **'In My Profile → My purchases, tap Pay by card or Yape. You can also pay cash at the optical store.'**
  String get inMyProfileMyPurchasesTapPayBy;

  /// No description provided for @inMyProfileMyPrescriptionsTheOptometristRecords.
  ///
  /// In en, this message translates to:
  /// **'In My Profile → My prescriptions. The optometrist records it after your eye examination at the optical store.'**
  String get inMyProfileMyPrescriptionsTheOptometristRecords;

  /// No description provided for @inMyProfileTapEditProfileToChange.
  ///
  /// In en, this message translates to:
  /// **'In My Profile, tap Edit profile to change your name, phone number or date of birth.'**
  String get inMyProfileTapEditProfileToChange;

  /// No description provided for @inMoreQuotationsPrepareThePatientSQuotation.
  ///
  /// In en, this message translates to:
  /// **'In More → Quotations, prepare the patient\'s quotation. In Sales and payments, record the sale and its payment.'**
  String get inMoreQuotationsPrepareThePatientSQuotation;

  /// No description provided for @inPatientsSearchForAPatientAndOpen.
  ///
  /// In en, this message translates to:
  /// **'In Patients, search for a patient and open their record. Use New patient to register them at the optical store.'**
  String get inPatientsSearchForAPatientAndOpen;

  /// No description provided for @inOrdersTrackYourOrderThroughTheWorkshop.
  ///
  /// In en, this message translates to:
  /// **'In Orders, track your order through the workshop, quality control and ready-for-pickup stages. You will also receive a notification.'**
  String get inOrdersTrackYourOrderThroughTheWorkshop;

  /// No description provided for @inConsultation.
  ///
  /// In en, this message translates to:
  /// **'In consultation ({value1})'**
  String inConsultation(String value1);

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgress;

  /// No description provided for @waiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get waiting;

  /// No description provided for @inProduction.
  ///
  /// In en, this message translates to:
  /// **'In production'**
  String get inProduction;

  /// No description provided for @inTheWaitingRoom.
  ///
  /// In en, this message translates to:
  /// **'In the waiting room'**
  String get inTheWaitingRoom;

  /// No description provided for @inTheWaitingRoom2.
  ///
  /// In en, this message translates to:
  /// **'In the waiting room'**
  String get inTheWaitingRoom2;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In stock'**
  String get inStock;

  /// No description provided for @inStockUnits.
  ///
  /// In en, this message translates to:
  /// **'In stock · {value1} units'**
  String inStockUnits(String value1);

  /// No description provided for @inTheWorkshop.
  ///
  /// In en, this message translates to:
  /// **'In the workshop ({value1})'**
  String inTheWorkshop(String value1);

  /// No description provided for @workshopLab.
  ///
  /// In en, this message translates to:
  /// **'Workshop / lab'**
  String get workshopLab;

  /// No description provided for @findYourStyle.
  ///
  /// In en, this message translates to:
  /// **'Find your style'**
  String get findYourStyle;

  /// No description provided for @satisfactionSurvey.
  ///
  /// In en, this message translates to:
  /// **'Satisfaction survey'**
  String get satisfactionSurvey;

  /// No description provided for @previousConditions.
  ///
  /// In en, this message translates to:
  /// **'Previous conditions'**
  String get previousConditions;

  /// No description provided for @stockIn.
  ///
  /// In en, this message translates to:
  /// **'Stock in'**
  String get stockIn;

  /// No description provided for @signInToMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Sign in to my account'**
  String get signInToMyAccount;

  /// No description provided for @estimatedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery:  '**
  String get estimatedDelivery;

  /// No description provided for @estimatedDelivery2.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery: {value1}'**
  String estimatedDelivery2(String value1);

  /// No description provided for @estimatedDelivery3.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery: {value1}.'**
  String estimatedDelivery3(String value1);

  /// No description provided for @estimatedDelivery4.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery: {value1}{value2}'**
  String estimatedDelivery4(String value1, String value2);

  /// No description provided for @deliveryToday.
  ///
  /// In en, this message translates to:
  /// **'Delivery today'**
  String get deliveryToday;

  /// No description provided for @deliveryRecorded.
  ///
  /// In en, this message translates to:
  /// **'Delivery recorded.'**
  String get deliveryRecorded;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery {value1}'**
  String delivery(String value1);

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @delivered2.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered2;

  /// No description provided for @delivered3.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered3;

  /// No description provided for @sending.
  ///
  /// In en, this message translates to:
  /// **'Sending...'**
  String get sending;

  /// No description provided for @submitRating.
  ///
  /// In en, this message translates to:
  /// **'Submit rating'**
  String get submitRating;

  /// No description provided for @submitResponse.
  ///
  /// In en, this message translates to:
  /// **'Submit response'**
  String get submitResponse;

  /// No description provided for @team.
  ///
  /// In en, this message translates to:
  /// **'{value1} team'**
  String team(String value1);

  /// No description provided for @unexpectedErrorTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unexpected error. Try again.'**
  String get unexpectedErrorTryAgain;

  /// No description provided for @timeToRestYourEyes.
  ///
  /// In en, this message translates to:
  /// **'Time to rest your eyes'**
  String get timeToRestYourEyes;

  /// No description provided for @thisFrameIsOutOfStockAtThis.
  ///
  /// In en, this message translates to:
  /// **'This frame is out of stock at this optical store.'**
  String get thisFrameIsOutOfStockAtThis;

  /// No description provided for @scan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scan;

  /// No description provided for @scanProduct.
  ///
  /// In en, this message translates to:
  /// **'Scan product'**
  String get scanProduct;

  /// No description provided for @enterTheFrameSSku.
  ///
  /// In en, this message translates to:
  /// **'Enter the frame\'s SKU.'**
  String get enterTheFrameSSku;

  /// No description provided for @enterTheReasonForTheDelay.
  ///
  /// In en, this message translates to:
  /// **'Enter the reason for the delay.'**
  String get enterTheReasonForTheDelay;

  /// No description provided for @enterTheFrameSName.
  ///
  /// In en, this message translates to:
  /// **'Enter the frame\'s name.'**
  String get enterTheFrameSName;

  /// No description provided for @enterTheSupplierSName.
  ///
  /// In en, this message translates to:
  /// **'Enter the supplier\'s name.'**
  String get enterTheSupplierSName;

  /// No description provided for @enterTheName.
  ///
  /// In en, this message translates to:
  /// **'Enter the name.'**
  String get enterTheName;

  /// No description provided for @enterTheDateAs24051990.
  ///
  /// In en, this message translates to:
  /// **'Enter the date as 24/05/1990.'**
  String get enterTheDateAs24051990;

  /// No description provided for @enterTheNewDateAsDdMmYyyy.
  ///
  /// In en, this message translates to:
  /// **'Enter the new date as dd/mm/yyyy.'**
  String get enterTheNewDateAsDdMmYyyy;

  /// No description provided for @enterTheTimesAsHhMmForExample.
  ///
  /// In en, this message translates to:
  /// **'Enter the times as HH:mm, for example 09:00.'**
  String get enterTheTimesAsHhMmForExample;

  /// No description provided for @enterYourFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name.'**
  String get enterYourFullName;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number.'**
  String get enterYourPhoneNumber;

  /// No description provided for @enterAValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get enterAValidEmailAddress;

  /// No description provided for @enterADiscountGreaterThanZeroAndUp.
  ///
  /// In en, this message translates to:
  /// **'Enter a discount greater than zero and up to 100%.'**
  String get enterADiscountGreaterThanZeroAndUp;

  /// No description provided for @enterARejectionReasonOfUpTo255.
  ///
  /// In en, this message translates to:
  /// **'Enter a rejection reason of up to 255 characters.'**
  String get enterARejectionReasonOfUpTo255;

  /// No description provided for @enterAPriceGreaterThanZero.
  ///
  /// In en, this message translates to:
  /// **'Enter a price greater than zero.'**
  String get enterAPriceGreaterThanZero;

  /// No description provided for @enterAValidLensPriceWithUpTo.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid lens price with up to two decimal places.'**
  String get enterAValidLensPriceWithUpTo;

  /// No description provided for @thisTimeSlotHasPassedChooseAnotherOne.
  ///
  /// In en, this message translates to:
  /// **'This time slot has passed. Choose another one.'**
  String get thisTimeSlotHasPassedChooseAnotherOne;

  /// No description provided for @sphere.
  ///
  /// In en, this message translates to:
  /// **'Sphere'**
  String get sphere;

  /// No description provided for @sphereAndCylinderInDioptersEG1.
  ///
  /// In en, this message translates to:
  /// **'Sphere and cylinder in diopters (e.g. -1.75); axis in degrees from 0 to 180.'**
  String get sphereAndCylinderInDioptersEG1;

  /// No description provided for @spanish.
  ///
  /// In en, this message translates to:
  /// **'Spanish'**
  String get spanish;

  /// No description provided for @thisAppointmentCannotBeRescheduled.
  ///
  /// In en, this message translates to:
  /// **'This appointment cannot be rescheduled.'**
  String get thisAppointmentCannotBeRescheduled;

  /// No description provided for @thisDeviceHasNoCameraSoVirtualTry.
  ///
  /// In en, this message translates to:
  /// **'This device has no camera, so virtual try-on is unavailable.'**
  String get thisDeviceHasNoCameraSoVirtualTry;

  /// No description provided for @thisPatientHasNoRecordedSales.
  ///
  /// In en, this message translates to:
  /// **'This patient has no recorded sales.'**
  String get thisPatientHasNoRecordedSales;

  /// No description provided for @eyeExamination.
  ///
  /// In en, this message translates to:
  /// **'Eye examination'**
  String get eyeExamination;

  /// No description provided for @completeEyeExamination.
  ///
  /// In en, this message translates to:
  /// **'Complete eye examination'**
  String get completeEyeExamination;

  /// No description provided for @comprehensiveEyeExamination.
  ///
  /// In en, this message translates to:
  /// **'Comprehensive eye examination'**
  String get comprehensiveEyeExamination;

  /// No description provided for @examinationAndPrescription.
  ///
  /// In en, this message translates to:
  /// **'Examination and prescription'**
  String get examinationAndPrescription;

  /// No description provided for @examination.
  ///
  /// In en, this message translates to:
  /// **'Examination'**
  String get examination;

  /// No description provided for @eyeExaminationLensesFrames.
  ///
  /// In en, this message translates to:
  /// **'Eye examination · Lenses · Frames'**
  String get eyeExaminationLensesFrames;

  /// No description provided for @patientRecords.
  ///
  /// In en, this message translates to:
  /// **'Patient records'**
  String get patientRecords;

  /// No description provided for @exploreFrames.
  ///
  /// In en, this message translates to:
  /// **'Explore Frames'**
  String get exploreFrames;

  /// No description provided for @exportAsCsv.
  ///
  /// In en, this message translates to:
  /// **'Export as CSV'**
  String get exportAsCsv;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export {value1}'**
  String export(String value1);

  /// No description provided for @digitalRecord.
  ///
  /// In en, this message translates to:
  /// **'DIGITAL RECORD'**
  String get digitalRecord;

  /// No description provided for @manufactured.
  ///
  /// In en, this message translates to:
  /// **'Manufactured'**
  String get manufactured;

  /// No description provided for @moreUnitsNeededToClearTheAlert.
  ///
  /// In en, this message translates to:
  /// **'{value1} more units needed to clear the alert'**
  String moreUnitsNeededToClearTheAlert(String value1);

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirth;

  /// No description provided for @dateOfBirthOptional.
  ///
  /// In en, this message translates to:
  /// **'Date of birth (optional)'**
  String get dateOfBirthOptional;

  /// No description provided for @patientRecord.
  ///
  /// In en, this message translates to:
  /// **'Patient Record'**
  String get patientRecord;

  /// No description provided for @upToDateEyeExaminationRecordsPrescriptionsAnd.
  ///
  /// In en, this message translates to:
  /// **'Up-to-date eye examination records, prescriptions and follow-ups.'**
  String get upToDateEyeExaminationRecordsPrescriptionsAnd;

  /// No description provided for @activeFilter.
  ///
  /// In en, this message translates to:
  /// **'Active filter: {value1}'**
  String activeFilter(String value1);

  /// No description provided for @professionalSignature.
  ///
  /// In en, this message translates to:
  /// **'Professional signature'**
  String get professionalSignature;

  /// No description provided for @shape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get shape;

  /// No description provided for @generating.
  ///
  /// In en, this message translates to:
  /// **'Generating...'**
  String get generating;

  /// No description provided for @generateQuotation.
  ///
  /// In en, this message translates to:
  /// **'Generate quotation'**
  String get generateQuotation;

  /// No description provided for @management.
  ///
  /// In en, this message translates to:
  /// **'Management'**
  String get management;

  /// No description provided for @motherWithGlaucomaFatherWithHighMyopia.
  ///
  /// In en, this message translates to:
  /// **'Mother with glaucoma, father with high myopia...'**
  String get motherWithGlaucomaFatherWithHighMyopia;

  /// No description provided for @thankYouForTrustingUs.
  ///
  /// In en, this message translates to:
  /// **'Thank you for trusting us.'**
  String get thankYouForTrustingUs;

  /// No description provided for @saving.
  ///
  /// In en, this message translates to:
  /// **'Saving...'**
  String get saving;

  /// No description provided for @saveMedicalHistory.
  ///
  /// In en, this message translates to:
  /// **'Save medical history'**
  String get saveMedicalHistory;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @savePatient.
  ///
  /// In en, this message translates to:
  /// **'Save patient'**
  String get savePatient;

  /// No description provided for @savePrice.
  ///
  /// In en, this message translates to:
  /// **'Save price'**
  String get savePrice;

  /// No description provided for @savePrescriptionAndFinish.
  ///
  /// In en, this message translates to:
  /// **'Save prescription and finish'**
  String get savePrescriptionAndFinish;

  /// No description provided for @saveReport.
  ///
  /// In en, this message translates to:
  /// **'Save report'**
  String get saveReport;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{value1} days ago'**
  String daysAgo(String value1);

  /// No description provided for @hAgo.
  ///
  /// In en, this message translates to:
  /// **'{value1} h ago'**
  String hAgo(String value1);

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get to;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @clinicalHistory.
  ///
  /// In en, this message translates to:
  /// **'Clinical history'**
  String get clinicalHistory;

  /// No description provided for @historyAndNewSale.
  ///
  /// In en, this message translates to:
  /// **'History and new sale'**
  String get historyAndNewSale;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello, {value1}'**
  String hello(String value1);

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @availableTime.
  ///
  /// In en, this message translates to:
  /// **'Available time'**
  String get availableTime;

  /// No description provided for @openingHours.
  ///
  /// In en, this message translates to:
  /// **'Opening hours'**
  String get openingHours;

  /// No description provided for @availableTimes.
  ///
  /// In en, this message translates to:
  /// **'Available times'**
  String get availableTimes;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @onlyTimeSlotsStartingLaterTodayCanBe.
  ///
  /// In en, this message translates to:
  /// **'Only time slots starting later today can be opened.'**
  String get onlyTimeSlotsStartingLaterTodayCanBe;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @inactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get inactive;

  /// No description provided for @signInWithYourStaffAccountTheOptical.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your staff account. The optical store\'s administrator assigns accounts and permissions.'**
  String get signInWithYourStaffAccountTheOptical;

  /// No description provided for @enterThePatientSName2To80.
  ///
  /// In en, this message translates to:
  /// **'Enter the patient\'s name (2 to 80 characters).'**
  String get enterThePatientSName2To80;

  /// No description provided for @enterThePatientSPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter the patient\'s phone number.'**
  String get enterThePatientSPhoneNumber;

  /// No description provided for @enterYourFullName2.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name.'**
  String get enterYourFullName2;

  /// No description provided for @enterYourPhoneNumber2.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number.'**
  String get enterYourPhoneNumber2;

  /// No description provided for @enterAValidEmailAddress2.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get enterAValidEmailAddress2;

  /// No description provided for @enterAValidPriceGreaterThanZeroWith.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price greater than zero with up to two decimal places.'**
  String get enterAValidPriceGreaterThanZeroWith;

  /// No description provided for @addStock.
  ///
  /// In en, this message translates to:
  /// **'Add stock'**
  String get addStock;

  /// No description provided for @signInAsAPatientToLeaveA.
  ///
  /// In en, this message translates to:
  /// **'Sign in as a patient to leave a rating.'**
  String get signInAsAPatientToLeaveA;

  /// No description provided for @signInAsAPatientAndSelectAn.
  ///
  /// In en, this message translates to:
  /// **'Sign in as a patient and select an available time slot.'**
  String get signInAsAPatientAndSelectAn;

  /// No description provided for @signInToEditYourProfile.
  ///
  /// In en, this message translates to:
  /// **'Sign in to edit your profile.'**
  String get signInToEditYourProfile;

  /// No description provided for @signInToViewYourNotifications.
  ///
  /// In en, this message translates to:
  /// **'Sign in to view your notifications.'**
  String get signInToViewYourNotifications;

  /// No description provided for @startConsultation.
  ///
  /// In en, this message translates to:
  /// **'Start consultation'**
  String get startConsultation;

  /// No description provided for @startClinicalConsultation.
  ///
  /// In en, this message translates to:
  /// **'Start clinical consultation'**
  String get startClinicalConsultation;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @inventory.
  ///
  /// In en, this message translates to:
  /// **'Inventory'**
  String get inventory;

  /// No description provided for @left.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get left;

  /// No description provided for @theAppointmentWasCanceledAndCannotBeAttended.
  ///
  /// In en, this message translates to:
  /// **'The appointment was canceled and cannot be attended.'**
  String get theAppointmentWasCanceledAndCannotBeAttended;

  /// No description provided for @thisAppointmentIsAlreadyCompletedViewItsClinical.
  ///
  /// In en, this message translates to:
  /// **'This appointment is already completed. View its clinical record.'**
  String get thisAppointmentIsAlreadyCompletedViewItsClinical;

  /// No description provided for @thePasswordMustContainAtLeastCharacters.
  ///
  /// In en, this message translates to:
  /// **'The password must contain at least {value1} characters.'**
  String thePasswordMustContainAtLeastCharacters(String value1);

  /// No description provided for @theTemporaryPasswordMustContainAtLeast8.
  ///
  /// In en, this message translates to:
  /// **'The temporary password must contain at least 8 characters.'**
  String get theTemporaryPasswordMustContainAtLeast8;

  /// No description provided for @thePreviousQuotationWasRejected.
  ///
  /// In en, this message translates to:
  /// **'The previous quotation was rejected: {value1}'**
  String thePreviousQuotationWasRejected(String value1);

  /// No description provided for @theQuotationWasRejected.
  ///
  /// In en, this message translates to:
  /// **'The quotation was rejected.'**
  String get theQuotationWasRejected;

  /// No description provided for @theReceivedQuotationDoesNotMatchThisApproved.
  ///
  /// In en, this message translates to:
  /// **'The received quotation does not match this approved sale.'**
  String get theReceivedQuotationDoesNotMatchThisApproved;

  /// No description provided for @theReceivedQuotationDoesNotMatchThisPrescription.
  ///
  /// In en, this message translates to:
  /// **'The received quotation does not match this prescription or currency.'**
  String get theReceivedQuotationDoesNotMatchThisPrescription;

  /// No description provided for @theDateOfBirthIsInvalid.
  ///
  /// In en, this message translates to:
  /// **'The date of birth is invalid.'**
  String get theDateOfBirthIsInvalid;

  /// No description provided for @theClinicalRecordAndPrescriptionWereSavedAnd.
  ///
  /// In en, this message translates to:
  /// **'The clinical record and prescription were saved, and the appointment is marked as completed.'**
  String get theClinicalRecordAndPrescriptionWereSavedAnd;

  /// No description provided for @theReceivedClinicalRecordDoesNotMatchThis.
  ///
  /// In en, this message translates to:
  /// **'The received clinical record does not match this appointment and patient.'**
  String get theReceivedClinicalRecordDoesNotMatchThis;

  /// No description provided for @theEndTimeMustBeLaterThanThe.
  ///
  /// In en, this message translates to:
  /// **'The end time must be later than the start time.'**
  String get theEndTimeMustBeLaterThanThe;

  /// No description provided for @theFrameWasCreatedButItsStockWas.
  ///
  /// In en, this message translates to:
  /// **'The frame was created, but its stock was not added. {value1}'**
  String theFrameWasCreatedButItsStockWas(String value1);

  /// No description provided for @theNewAppointmentIsBookedButThePrevious.
  ///
  /// In en, this message translates to:
  /// **'The new appointment is booked, but the previous one could not be canceled. Retry to complete rescheduling; no additional booking will be created.'**
  String get theNewAppointmentIsBookedButThePrevious;

  /// No description provided for @theNewDateMustBeLaterThanThe.
  ///
  /// In en, this message translates to:
  /// **'The new date must be later than the current delivery date.'**
  String get theNewDateMustBeLaterThanThe;

  /// No description provided for @thePrescriptionWasSavedButTheAppointmentCould.
  ///
  /// In en, this message translates to:
  /// **'The prescription was saved, but the appointment could not be closed: {value1}'**
  String thePrescriptionWasSavedButTheAppointmentCould(String value1);

  /// No description provided for @thePrescriptionIsAlreadySavedRetryToClose.
  ///
  /// In en, this message translates to:
  /// **'The prescription is already saved. Retry to close the appointment.'**
  String get thePrescriptionIsAlreadySavedRetryToClose;

  /// No description provided for @theSaleForThisQuotationIsAlreadyRecorded.
  ///
  /// In en, this message translates to:
  /// **'The sale for this quotation is already recorded.'**
  String get theSaleForThisQuotationIsAlreadyRecorded;

  /// No description provided for @theReceivedSaleDoesNotMatchThisPatient.
  ///
  /// In en, this message translates to:
  /// **'The received sale does not match this patient and quotation.'**
  String get theReceivedSaleDoesNotMatchThisPatient;

  /// No description provided for @theReceivedSaleDoesNotMatchTheRequested.
  ///
  /// In en, this message translates to:
  /// **'The received sale does not match the requested patient or quotation.'**
  String get theReceivedSaleDoesNotMatchTheRequested;

  /// No description provided for @theSaleIsStillAwaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'The sale is still awaiting payment.'**
  String get theSaleIsStillAwaitingPayment;

  /// No description provided for @theOpticalStoreWillAssignTheTypeOf.
  ///
  /// In en, this message translates to:
  /// **'The optical store will assign the type of care'**
  String get theOpticalStoreWillAssignTheTypeOf;

  /// No description provided for @theOpticalStoreWillReviewYourRequestAnd.
  ///
  /// In en, this message translates to:
  /// **'The optical store will review your request and notify you of the type of care.'**
  String get theOpticalStoreWillReviewYourRequestAnd;

  /// No description provided for @laboratory.
  ///
  /// In en, this message translates to:
  /// **'Laboratory'**
  String get laboratory;

  /// No description provided for @staffAccountsAreCreatedByTheOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Staff accounts are created by the optical store\'s administrator.'**
  String get staffAccountsAreCreatedByTheOpticalStore;

  /// No description provided for @theReceivedRecordsDoNotBelongToThis.
  ///
  /// In en, this message translates to:
  /// **'The received records do not belong to this patient.'**
  String get theReceivedRecordsDoNotBelongToThis;

  /// No description provided for @notesCanContainUpTo500Characters.
  ///
  /// In en, this message translates to:
  /// **'Notes can contain up to 500 characters.'**
  String get notesCanContainUpTo500Characters;

  /// No description provided for @theSalesDoNotBelongToThisPatient.
  ///
  /// In en, this message translates to:
  /// **'The sales do not belong to this patient.'**
  String get theSalesDoNotBelongToThisPatient;

  /// No description provided for @theReceivedSalesDoNotBelongToThis.
  ///
  /// In en, this message translates to:
  /// **'The received sales do not belong to this patient.'**
  String get theReceivedSalesDoNotBelongToThis;

  /// No description provided for @lens.
  ///
  /// In en, this message translates to:
  /// **'Lens'**
  String get lens;

  /// No description provided for @lensMarkedAsManufactured.
  ///
  /// In en, this message translates to:
  /// **'Lens marked as manufactured.'**
  String get lensMarkedAsManufactured;

  /// No description provided for @lenses.
  ///
  /// In en, this message translates to:
  /// **'Lenses'**
  String get lenses;

  /// No description provided for @lensesMarkedAsManufactured.
  ///
  /// In en, this message translates to:
  /// **'Lenses marked as manufactured.'**
  String get lensesMarkedAsManufactured;

  /// No description provided for @lenses2.
  ///
  /// In en, this message translates to:
  /// **'Lenses {value1}'**
  String lenses2(String value1);

  /// No description provided for @prescriptionLenses.
  ///
  /// In en, this message translates to:
  /// **'Prescription lenses'**
  String get prescriptionLenses;

  /// No description provided for @prescriptionLensesFrame.
  ///
  /// In en, this message translates to:
  /// **'Prescription lenses + frame'**
  String get prescriptionLensesFrame;

  /// No description provided for @available3.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available3;

  /// No description provided for @readyForPickup.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup'**
  String get readyForPickup;

  /// No description provided for @call.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get call;

  /// No description provided for @arrive10MinutesBeforeYourAppointment.
  ///
  /// In en, this message translates to:
  /// **'Arrive 10 minutes before your appointment.'**
  String get arrive10MinutesBeforeYourAppointment;

  /// No description provided for @theMenuDependsOnYourRoleIfAn.
  ///
  /// In en, this message translates to:
  /// **'The menu depends on your role. If an option is missing, ask your optical store\'s administrator.'**
  String get theMenuDependsOnYourRoleIfAn;

  /// No description provided for @lensesCanBeMarkedWhenTheOrderIs.
  ///
  /// In en, this message translates to:
  /// **'Lenses can be marked when the order is in the workshop.'**
  String get lensesCanBeMarkedWhenTheOrderIs;

  /// No description provided for @cardAndYapePaymentsTakePlaceOnMercado.
  ///
  /// In en, this message translates to:
  /// **'Card and Yape payments take place on Mercado Pago\'s website. OptiFlow does not view or store your card details.'**
  String get cardAndYapePaymentsTakePlaceOnMercado;

  /// No description provided for @wed.
  ///
  /// In en, this message translates to:
  /// **'WED'**
  String get wed;

  /// No description provided for @opticalStoreMap.
  ///
  /// In en, this message translates to:
  /// **'Optical store map'**
  String get opticalStoreMap;

  /// No description provided for @mark.
  ///
  /// In en, this message translates to:
  /// **'Mark'**
  String get mark;

  /// No description provided for @markAsRead.
  ///
  /// In en, this message translates to:
  /// **'Mark as read'**
  String get markAsRead;

  /// No description provided for @markAll.
  ///
  /// In en, this message translates to:
  /// **'Mark all'**
  String get markAll;

  /// No description provided for @material.
  ///
  /// In en, this message translates to:
  /// **'Material'**
  String get material;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @myAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get myAccount;

  /// No description provided for @myEyeHealth.
  ///
  /// In en, this message translates to:
  /// **'My eye health'**
  String get myEyeHealth;

  /// No description provided for @lookStraightAheadAndKeepYourFaceInside.
  ///
  /// In en, this message translates to:
  /// **'Look straight ahead and keep your face inside the guide'**
  String get lookStraightAheadAndKeepYourFaceInside;

  /// No description provided for @myOrders.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get myOrders;

  /// No description provided for @myAppointments.
  ///
  /// In en, this message translates to:
  /// **'My appointments'**
  String get myAppointments;

  /// No description provided for @myAppointmentsPrescriptionAndFrames.
  ///
  /// In en, this message translates to:
  /// **'My appointments, prescription and frames'**
  String get myAppointmentsPrescriptionAndFrames;

  /// No description provided for @myPurchases.
  ///
  /// In en, this message translates to:
  /// **'My purchases'**
  String get myPurchases;

  /// No description provided for @myOrders2.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get myOrders2;

  /// No description provided for @myOptiflowPoints.
  ///
  /// In en, this message translates to:
  /// **'My OptiFlow points'**
  String get myOptiflowPoints;

  /// No description provided for @myPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'My prescriptions'**
  String get myPrescriptions;

  /// No description provided for @fixedAmountS.
  ///
  /// In en, this message translates to:
  /// **'Fixed amount (S/)'**
  String get fixedAmountS;

  /// No description provided for @frame.
  ///
  /// In en, this message translates to:
  /// **'Frame'**
  String get frame;

  /// No description provided for @frameRegistered.
  ///
  /// In en, this message translates to:
  /// **'Frame registered'**
  String get frameRegistered;

  /// No description provided for @frame2.
  ///
  /// In en, this message translates to:
  /// **'Frame {value1}'**
  String frame2(String value1);

  /// No description provided for @frame3.
  ///
  /// In en, this message translates to:
  /// **'Frame: {value1}'**
  String frame3(String value1);

  /// No description provided for @reasonOptionalEGSchoolCampaign.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional), e.g. School campaign'**
  String get reasonOptionalEGSchoolCampaign;

  /// No description provided for @reasonForVisitVisualAcuityFindings.
  ///
  /// In en, this message translates to:
  /// **'Reason for visit, visual acuity, findings...'**
  String get reasonForVisitVisualAcuityFindings;

  /// No description provided for @reasonForRejection.
  ///
  /// In en, this message translates to:
  /// **'Reason for rejection'**
  String get reasonForRejection;

  /// No description provided for @reasonForDelay.
  ///
  /// In en, this message translates to:
  /// **'Reason for delay'**
  String get reasonForDelay;

  /// No description provided for @movements.
  ///
  /// In en, this message translates to:
  /// **'Movements · {value1}'**
  String movements(String value1);

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @moreTools.
  ///
  /// In en, this message translates to:
  /// **'More tools'**
  String get moreTools;

  /// No description provided for @minCharacters.
  ///
  /// In en, this message translates to:
  /// **'Min. {value1} characters'**
  String minCharacters(String value1);

  /// No description provided for @minimum.
  ///
  /// In en, this message translates to:
  /// **'Minimum'**
  String get minimum;

  /// No description provided for @atLeastCharacters.
  ///
  /// In en, this message translates to:
  /// **'At least {value1} characters'**
  String atLeastCharacters(String value1);

  /// No description provided for @noOtherPatientCanViewYourInformation.
  ///
  /// In en, this message translates to:
  /// **'No other patient can view your information.'**
  String get noOtherPatientCanViewYourInformation;

  /// No description provided for @weCouldNotFindThisAppointment.
  ///
  /// In en, this message translates to:
  /// **'We could not find this appointment.'**
  String get weCouldNotFindThisAppointment;

  /// No description provided for @thereAreNoAppointmentsWaitingForConsultationToday.
  ///
  /// In en, this message translates to:
  /// **'There are no appointments waiting for consultation today.'**
  String get thereAreNoAppointmentsWaitingForConsultationToday;

  /// No description provided for @thereIsNoDataForThisMonth.
  ///
  /// In en, this message translates to:
  /// **'There is no data for this month.'**
  String get thereIsNoDataForThisMonth;

  /// No description provided for @thereAreNoAvailableTimesForThisDate.
  ///
  /// In en, this message translates to:
  /// **'There are no available times for this date.'**
  String get thereAreNoAvailableTimesForThisDate;

  /// No description provided for @thereAreNoAvailableTimesForThisDay.
  ///
  /// In en, this message translates to:
  /// **'There are no available times for this day.'**
  String get thereAreNoAvailableTimesForThisDay;

  /// No description provided for @thereAreNoFramesInThisCategoryYet.
  ///
  /// In en, this message translates to:
  /// **'There are no frames in this category yet.'**
  String get thereAreNoFramesInThisCategoryYet;

  /// No description provided for @noFramesMatchYourSearch.
  ///
  /// In en, this message translates to:
  /// **'No frames match your search.'**
  String get noFramesMatchYourSearch;

  /// No description provided for @thereAreNoMoreAppointmentsToday.
  ///
  /// In en, this message translates to:
  /// **'There are no more appointments today.'**
  String get thereAreNoMoreAppointmentsToday;

  /// No description provided for @noPatientsMatchThoseCriteria.
  ///
  /// In en, this message translates to:
  /// **'No patients match those criteria.'**
  String get noPatientsMatchThoseCriteria;

  /// No description provided for @noPatientsMatchYourSearch.
  ///
  /// In en, this message translates to:
  /// **'No patients match your search.'**
  String get noPatientsMatchYourSearch;

  /// No description provided for @thereAreNoRegisteredSuppliers.
  ///
  /// In en, this message translates to:
  /// **'There are no registered suppliers.'**
  String get thereAreNoRegisteredSuppliers;

  /// No description provided for @thereAreNoOpenTimeSlotsThatDay.
  ///
  /// In en, this message translates to:
  /// **'There are no open time slots that day.'**
  String get thereAreNoOpenTimeSlotsThatDay;

  /// No description provided for @thereAreNoAvailableSlotsTheAdministratorCan.
  ///
  /// In en, this message translates to:
  /// **'There are no available slots. The administrator can open them in More > Opening hours.'**
  String get thereAreNoAvailableSlotsTheAdministratorCan;

  /// No description provided for @thereIsNoConfirmedBooking.
  ///
  /// In en, this message translates to:
  /// **'There is no confirmed booking.'**
  String get thereIsNoConfirmedBooking;

  /// No description provided for @thereAreNoOpticalStoresWithin5Km.
  ///
  /// In en, this message translates to:
  /// **'There are no optical stores within 5 km.'**
  String get thereAreNoOpticalStoresWithin5Km;

  /// No description provided for @thereAreNoOpticalStoresAvailableForBooking.
  ///
  /// In en, this message translates to:
  /// **'There are no optical stores available for booking.'**
  String get thereAreNoOpticalStoresAvailableForBooking;

  /// No description provided for @thereAreNoOrdersAtThisStage.
  ///
  /// In en, this message translates to:
  /// **'There are no orders at this stage.'**
  String get thereAreNoOrdersAtThisStage;

  /// No description provided for @theRequestedPatientWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The requested patient was not found.'**
  String get theRequestedPatientWasNotFound;

  /// No description provided for @thePatientWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The patient was not found.'**
  String get thePatientWasNotFound;

  /// No description provided for @thisPatientSAppointmentWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'This patient\'s appointment was not found.'**
  String get thisPatientSAppointmentWasNotFound;

  /// No description provided for @theAppointmentWasNotFound.
  ///
  /// In en, this message translates to:
  /// **'The appointment was not found.'**
  String get theAppointmentWasNotFound;

  /// No description provided for @theFrameWasNotFoundOrCouldNot.
  ///
  /// In en, this message translates to:
  /// **'The frame was not found or could not be loaded.'**
  String get theFrameWasNotFoundOrCouldNot;

  /// No description provided for @timeSlotsCouldNotBeOpened.
  ///
  /// In en, this message translates to:
  /// **'Time slots could not be opened.'**
  String get timeSlotsCouldNotBeOpened;

  /// No description provided for @opticalStoresCouldNotBeSearched.
  ///
  /// In en, this message translates to:
  /// **'Optical stores could not be searched.'**
  String get opticalStoresCouldNotBeSearched;

  /// No description provided for @stockAlertsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Stock alerts could not be loaded.'**
  String get stockAlertsCouldNotBeLoaded;

  /// No description provided for @appointmentsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Appointments could not be loaded.'**
  String get appointmentsCouldNotBeLoaded;

  /// No description provided for @opticalStoresCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Optical stores could not be loaded.'**
  String get opticalStoresCouldNotBeLoaded;

  /// No description provided for @opticalStoresCouldNotBeLoadedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Optical stores could not be loaded. Try again.'**
  String get opticalStoresCouldNotBeLoadedTryAgain;

  /// No description provided for @opticalStoresCouldNotBeLoadedCheckYour.
  ///
  /// In en, this message translates to:
  /// **'Optical stores could not be loaded. Check your connection and try again.'**
  String get opticalStoresCouldNotBeLoadedCheckYour;

  /// No description provided for @ordersCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Orders could not be loaded.'**
  String get ordersCouldNotBeLoaded;

  /// No description provided for @availableTimesCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Available times could not be loaded.'**
  String get availableTimesCouldNotBeLoaded;

  /// No description provided for @movementsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Movements could not be loaded.'**
  String get movementsCouldNotBeLoaded;

  /// No description provided for @patientsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Patients could not be loaded.'**
  String get patientsCouldNotBeLoaded;

  /// No description provided for @suppliersCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Suppliers could not be loaded.'**
  String get suppliersCouldNotBeLoaded;

  /// No description provided for @timeSlotsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Time slots could not be loaded.'**
  String get timeSlotsCouldNotBeLoaded;

  /// No description provided for @yourAppointmentsCouldNotBeLoadedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Your appointments could not be loaded. Try again.'**
  String get yourAppointmentsCouldNotBeLoadedTryAgain;

  /// No description provided for @yourPurchasesCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Your purchases could not be loaded.'**
  String get yourPurchasesCouldNotBeLoaded;

  /// No description provided for @yourDetailsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Your details could not be loaded.'**
  String get yourDetailsCouldNotBeLoaded;

  /// No description provided for @yourNotificationsCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Your notifications could not be loaded.'**
  String get yourNotificationsCouldNotBeLoaded;

  /// No description provided for @mercadoPagoCouldNotBeOpened.
  ///
  /// In en, this message translates to:
  /// **'Mercado Pago could not be opened.'**
  String get mercadoPagoCouldNotBeOpened;

  /// No description provided for @mercadoPagoCouldNotBeOpenedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Mercado Pago could not be opened. Try again.'**
  String get mercadoPagoCouldNotBeOpenedTryAgain;

  /// No description provided for @theCameraCouldNotBeOpenedTapTo.
  ///
  /// In en, this message translates to:
  /// **'The camera could not be opened. Tap to retry or enter the SKU below.'**
  String get theCameraCouldNotBeOpenedTapTo;

  /// No description provided for @faceDetectionCouldNotBeEnabled.
  ///
  /// In en, this message translates to:
  /// **'Face detection could not be enabled'**
  String get faceDetectionCouldNotBeEnabled;

  /// No description provided for @thePriceCouldNotBeUpdated.
  ///
  /// In en, this message translates to:
  /// **'The price could not be updated.'**
  String get thePriceCouldNotBeUpdated;

  /// No description provided for @theAppointmentCouldNotBeBooked.
  ///
  /// In en, this message translates to:
  /// **'The appointment could not be booked.'**
  String get theAppointmentCouldNotBeBooked;

  /// No description provided for @theAppointmentCouldNotBeCanceled.
  ///
  /// In en, this message translates to:
  /// **'The appointment could not be canceled.'**
  String get theAppointmentCouldNotBeCanceled;

  /// No description provided for @theFrameCatalogCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'The frame catalog could not be loaded.'**
  String get theFrameCatalogCouldNotBeLoaded;

  /// No description provided for @theCatalogCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'The catalog could not be loaded.'**
  String get theCatalogCouldNotBeLoaded;

  /// No description provided for @yourOpticalStoreSInventoryCouldNotBe.
  ///
  /// In en, this message translates to:
  /// **'Your optical store\'s inventory could not be loaded.'**
  String get yourOpticalStoreSInventoryCouldNotBe;

  /// No description provided for @staffMembersCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'Staff members could not be loaded.'**
  String get staffMembersCouldNotBeLoaded;

  /// No description provided for @theReportCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'The report could not be loaded.'**
  String get theReportCouldNotBeLoaded;

  /// No description provided for @theClinicalSummaryCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'The clinical summary could not be loaded.'**
  String get theClinicalSummaryCouldNotBeLoaded;

  /// No description provided for @theAgendaCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'The agenda could not be loaded.'**
  String get theAgendaCouldNotBeLoaded;

  /// No description provided for @theOrderCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'The order could not be loaded.'**
  String get theOrderCouldNotBeLoaded;

  /// No description provided for @thePrescriptionCouldNotBeLoaded.
  ///
  /// In en, this message translates to:
  /// **'The prescription could not be loaded.'**
  String get thePrescriptionCouldNotBeLoaded;

  /// No description provided for @theQuotationCouldNotBeCompletedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'The quotation could not be completed. Try again.'**
  String get theQuotationCouldNotBeCompletedTryAgain;

  /// No description provided for @theOperationCouldNotBeCompletedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'The operation could not be completed. Try again.'**
  String get theOperationCouldNotBeCompletedTryAgain;

  /// No description provided for @theRequestCouldNotBeCompleted.
  ///
  /// In en, this message translates to:
  /// **'The request could not be completed ({value1}).'**
  String theRequestCouldNotBeCompleted(String value1);

  /// No description provided for @theSaleCouldNotBeCompletedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'The sale could not be completed. Try again.'**
  String get theSaleCouldNotBeCompletedTryAgain;

  /// No description provided for @theBookingCouldNotBeConfirmedCheckYour.
  ///
  /// In en, this message translates to:
  /// **'The booking could not be confirmed. Check your appointments before trying again.'**
  String get theBookingCouldNotBeConfirmedCheckYour;

  /// No description provided for @theRatingCouldNotBeSent.
  ///
  /// In en, this message translates to:
  /// **'The rating could not be sent.'**
  String get theRatingCouldNotBeSent;

  /// No description provided for @yourResponseCouldNotBeSent.
  ///
  /// In en, this message translates to:
  /// **'Your response could not be sent.'**
  String get yourResponseCouldNotBeSent;

  /// No description provided for @theReportCouldNotBeExported.
  ///
  /// In en, this message translates to:
  /// **'The report could not be exported.'**
  String get theReportCouldNotBeExported;

  /// No description provided for @theFileCouldNotBeSaved.
  ///
  /// In en, this message translates to:
  /// **'The file could not be saved.'**
  String get theFileCouldNotBeSaved;

  /// No description provided for @theChangeCouldNotBeSaved.
  ///
  /// In en, this message translates to:
  /// **'The change could not be saved.'**
  String get theChangeCouldNotBeSaved;

  /// No description provided for @theOpticalStoreCouldNotBeSaved.
  ///
  /// In en, this message translates to:
  /// **'The optical store could not be saved.'**
  String get theOpticalStoreCouldNotBeSaved;

  /// No description provided for @yourProfileCouldNotBeSaved.
  ///
  /// In en, this message translates to:
  /// **'Your profile could not be saved.'**
  String get yourProfileCouldNotBeSaved;

  /// No description provided for @thePatientCouldNotBeRegistered.
  ///
  /// In en, this message translates to:
  /// **'The patient could not be registered.'**
  String get thePatientCouldNotBeRegistered;

  /// No description provided for @theSupplierCouldNotBeRegistered.
  ///
  /// In en, this message translates to:
  /// **'The supplier could not be registered.'**
  String get theSupplierCouldNotBeRegistered;

  /// No description provided for @theFrameCouldNotBeRegistered.
  ///
  /// In en, this message translates to:
  /// **'The frame could not be registered.'**
  String get theFrameCouldNotBeRegistered;

  /// No description provided for @theAppointmentCouldNotBeRescheduled.
  ///
  /// In en, this message translates to:
  /// **'The appointment could not be rescheduled.'**
  String get theAppointmentCouldNotBeRescheduled;

  /// No description provided for @theClosureOfThisAppointmentCouldNotBe.
  ///
  /// In en, this message translates to:
  /// **'The closure of this appointment could not be verified.'**
  String get theClosureOfThisAppointmentCouldNotBe;

  /// No description provided for @theSavedMedicalHistoryCouldNotBeVerified.
  ///
  /// In en, this message translates to:
  /// **'The saved medical history could not be verified.'**
  String get theSavedMedicalHistoryCouldNotBeVerified;

  /// No description provided for @theStockEntryCouldNotBeVerifiedCheck.
  ///
  /// In en, this message translates to:
  /// **'The stock entry could not be verified. Check movements before retrying.'**
  String get theStockEntryCouldNotBeVerifiedCheck;

  /// No description provided for @theExaminationRecordCouldNotBeVerified.
  ///
  /// In en, this message translates to:
  /// **'The examination record could not be verified.'**
  String get theExaminationRecordCouldNotBeVerified;

  /// No description provided for @noUpcomingAppointments.
  ///
  /// In en, this message translates to:
  /// **'No upcoming appointments.'**
  String get noUpcomingAppointments;

  /// No description provided for @youHaveNoCanceledAppointments.
  ///
  /// In en, this message translates to:
  /// **'You have no canceled appointments.'**
  String get youHaveNoCanceledAppointments;

  /// No description provided for @youHaveNoUpcomingAppointments.
  ///
  /// In en, this message translates to:
  /// **'You have no upcoming appointments'**
  String get youHaveNoUpcomingAppointments;

  /// No description provided for @youHaveNoUpcomingAppointments2.
  ///
  /// In en, this message translates to:
  /// **'You have no upcoming appointments.'**
  String get youHaveNoUpcomingAppointments2;

  /// No description provided for @youHaveNoMoreActiveOrders.
  ///
  /// In en, this message translates to:
  /// **'You have no more active orders'**
  String get youHaveNoMoreActiveOrders;

  /// No description provided for @youHaveNoMoreDeliveredOrders.
  ///
  /// In en, this message translates to:
  /// **'You have no more delivered orders'**
  String get youHaveNoMoreDeliveredOrders;

  /// No description provided for @youHaveNoNotificationsYet.
  ///
  /// In en, this message translates to:
  /// **'You have no notifications yet.'**
  String get youHaveNoNotificationsYet;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullName;

  /// No description provided for @nameOrBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Name or business name'**
  String get nameOrBusinessName;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsToTellYouAboutYourAppointmentsAnd.
  ///
  /// In en, this message translates to:
  /// **'Notifications: to tell you about your appointments and order progress.'**
  String get notificationsToTellYouAboutYourAppointmentsAnd;

  /// No description provided for @newAppointment.
  ///
  /// In en, this message translates to:
  /// **'New appointment'**
  String get newAppointment;

  /// No description provided for @newQuotation.
  ///
  /// In en, this message translates to:
  /// **'New quotation'**
  String get newQuotation;

  /// No description provided for @newDeliveryDate.
  ///
  /// In en, this message translates to:
  /// **'New delivery date'**
  String get newDeliveryDate;

  /// No description provided for @newFrame.
  ///
  /// In en, this message translates to:
  /// **'New frame'**
  String get newFrame;

  /// No description provided for @newSale.
  ///
  /// In en, this message translates to:
  /// **'New sale'**
  String get newSale;

  /// No description provided for @newPatient.
  ///
  /// In en, this message translates to:
  /// **'New Patient'**
  String get newPatient;

  /// No description provided for @newStaffMember.
  ///
  /// In en, this message translates to:
  /// **'New staff member'**
  String get newStaffMember;

  /// No description provided for @newPatient2.
  ///
  /// In en, this message translates to:
  /// **'New patient'**
  String get newPatient2;

  /// No description provided for @newPriceS.
  ///
  /// In en, this message translates to:
  /// **'New price (S/)'**
  String get newPriceS;

  /// No description provided for @newSupplier.
  ///
  /// In en, this message translates to:
  /// **'New supplier'**
  String get newSupplier;

  /// No description provided for @newThisMonth.
  ///
  /// In en, this message translates to:
  /// **'New this month'**
  String get newThisMonth;

  /// No description provided for @examinationNotes.
  ///
  /// In en, this message translates to:
  /// **'EXAMINATION NOTES'**
  String get examinationNotes;

  /// No description provided for @notesAndInstructions.
  ///
  /// In en, this message translates to:
  /// **'NOTES AND INSTRUCTIONS'**
  String get notesAndInstructions;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @eye.
  ///
  /// In en, this message translates to:
  /// **'Eye'**
  String get eye;

  /// No description provided for @rightEye.
  ///
  /// In en, this message translates to:
  /// **'Right eye'**
  String get rightEye;

  /// No description provided for @leftEye.
  ///
  /// In en, this message translates to:
  /// **'Left eye'**
  String get leftEye;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get optional;

  /// No description provided for @optional0To4.
  ///
  /// In en, this message translates to:
  /// **'Optional · 0 to 4'**
  String get optional0To4;

  /// No description provided for @optionalDdMmYyyy.
  ///
  /// In en, this message translates to:
  /// **'Optional · dd/mm/yyyy'**
  String get optionalDdMmYyyy;

  /// No description provided for @operation.
  ///
  /// In en, this message translates to:
  /// **'Operation'**
  String get operation;

  /// No description provided for @optiflowVersion.
  ///
  /// In en, this message translates to:
  /// **'OptiFlow · Version {value1}'**
  String optiflowVersion(String value1);

  /// No description provided for @optometrist.
  ///
  /// In en, this message translates to:
  /// **'Optometrist'**
  String get optometrist;

  /// No description provided for @optiflowOptometrist.
  ///
  /// In en, this message translates to:
  /// **'OptiFlow optometrist'**
  String get optiflowOptometrist;

  /// No description provided for @opticalStoreOptometrist.
  ///
  /// In en, this message translates to:
  /// **'Optical store optometrist'**
  String get opticalStoreOptometrist;

  /// No description provided for @workOrderOt.
  ///
  /// In en, this message translates to:
  /// **'Work order OT-{value1}'**
  String workOrderOt(String value1);

  /// No description provided for @delayedOrder.
  ///
  /// In en, this message translates to:
  /// **'Delayed order'**
  String get delayedOrder;

  /// No description provided for @workOrder.
  ///
  /// In en, this message translates to:
  /// **'Work order'**
  String get workOrder;

  /// No description provided for @orderMovedTo.
  ///
  /// In en, this message translates to:
  /// **'Order moved to {value1}.'**
  String orderMovedTo(String value1);

  /// No description provided for @orderSentToTheLaboratory.
  ///
  /// In en, this message translates to:
  /// **'Order sent to the laboratory.'**
  String get orderSentToTheLaboratory;

  /// No description provided for @sortByDate.
  ///
  /// In en, this message translates to:
  /// **'Sort by date'**
  String get sortByDate;

  /// No description provided for @tryingOnNow.
  ///
  /// In en, this message translates to:
  /// **'TRYING ON NOW'**
  String get tryingOnNow;

  /// No description provided for @virtualTryOn.
  ///
  /// In en, this message translates to:
  /// **'VIRTUAL TRY-ON'**
  String get virtualTryOn;

  /// No description provided for @patient.
  ///
  /// In en, this message translates to:
  /// **'Patient'**
  String get patient;

  /// No description provided for @activePatient.
  ///
  /// In en, this message translates to:
  /// **'Active patient'**
  String get activePatient;

  /// No description provided for @registeredPatient.
  ///
  /// In en, this message translates to:
  /// **'Registered patient'**
  String get registeredPatient;

  /// No description provided for @patients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get patients;

  /// No description provided for @recentPatients.
  ///
  /// In en, this message translates to:
  /// **'Recent patients'**
  String get recentPatients;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @paidWithCloseTheSaleToIssueThe.
  ///
  /// In en, this message translates to:
  /// **'Paid with {value1}. Close the sale to issue the receipt.'**
  String paidWithCloseTheSaleToIssueThe(String value1);

  /// No description provided for @paidAwaitingClosure.
  ///
  /// In en, this message translates to:
  /// **'Paid · awaiting closure'**
  String get paidAwaitingClosure;

  /// No description provided for @payByCardOrYape.
  ///
  /// In en, this message translates to:
  /// **'Pay by card or Yape'**
  String get payByCardOrYape;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @paymentConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed'**
  String get paymentConfirmed;

  /// No description provided for @paymentPending.
  ///
  /// In en, this message translates to:
  /// **'Payment pending'**
  String get paymentPending;

  /// No description provided for @payments.
  ///
  /// In en, this message translates to:
  /// **'Payments'**
  String get payments;

  /// No description provided for @toPayByCardOrYapeThePatient.
  ///
  /// In en, this message translates to:
  /// **'To pay by card or Yape, the patient opens My purchases in their app and taps Pay.'**
  String get toPayByCardOrYapeThePatient;

  /// No description provided for @moveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to {value1}'**
  String moveTo(String value1);

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @order2.
  ///
  /// In en, this message translates to:
  /// **'Order #{value1}'**
  String order2(String value1);

  /// No description provided for @order3.
  ///
  /// In en, this message translates to:
  /// **'Order #{value1} · {value2}'**
  String order3(String value1, String value2);

  /// No description provided for @activeOrder.
  ///
  /// In en, this message translates to:
  /// **'Active order'**
  String get activeOrder;

  /// No description provided for @orderNotFound.
  ///
  /// In en, this message translates to:
  /// **'Order not found.'**
  String get orderNotFound;

  /// No description provided for @orderReceived.
  ///
  /// In en, this message translates to:
  /// **'Order received'**
  String get orderReceived;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get orders;

  /// No description provided for @deliveredOrders.
  ///
  /// In en, this message translates to:
  /// **'Delivered orders'**
  String get deliveredOrders;

  /// No description provided for @readyOrders.
  ///
  /// In en, this message translates to:
  /// **'Ready orders'**
  String get readyOrders;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @awaitingConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Awaiting confirmation'**
  String get awaitingConfirmation;

  /// No description provided for @awaitingPayment.
  ///
  /// In en, this message translates to:
  /// **'Awaiting payment'**
  String get awaitingPayment;

  /// No description provided for @pendingAndSent.
  ///
  /// In en, this message translates to:
  /// **'Pending and sent'**
  String get pendingAndSent;

  /// No description provided for @pending2.
  ///
  /// In en, this message translates to:
  /// **'Pending · {value1}'**
  String pending2(String value1);

  /// No description provided for @penicillinPollen.
  ///
  /// In en, this message translates to:
  /// **'Penicillin, pollen'**
  String get penicillinPollen;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated.'**
  String get profileUpdated;

  /// No description provided for @phonePermissions.
  ///
  /// In en, this message translates to:
  /// **'Phone permissions'**
  String get phonePermissions;

  /// No description provided for @staff.
  ///
  /// In en, this message translates to:
  /// **'Staff'**
  String get staff;

  /// No description provided for @clinicalStaff.
  ///
  /// In en, this message translates to:
  /// **'Clinical staff'**
  String get clinicalStaff;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @toBeAssignedAtTheOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'To be assigned at the optical store'**
  String get toBeAssignedAtTheOpticalStore;

  /// No description provided for @toBeConfirmed.
  ///
  /// In en, this message translates to:
  /// **'To be confirmed'**
  String get toBeConfirmed;

  /// No description provided for @forExampleAt.
  ///
  /// In en, this message translates to:
  /// **'For example, at {value1}.'**
  String forExampleAt(String value1);

  /// No description provided for @awaitingManufacture.
  ///
  /// In en, this message translates to:
  /// **'Awaiting manufacture'**
  String get awaitingManufacture;

  /// No description provided for @percentage.
  ///
  /// In en, this message translates to:
  /// **'Percentage'**
  String get percentage;

  /// No description provided for @priceS.
  ///
  /// In en, this message translates to:
  /// **'Price (S/)'**
  String get priceS;

  /// No description provided for @priceUpdatedTo.
  ///
  /// In en, this message translates to:
  /// **'Price updated to {value1}.'**
  String priceUpdatedTo(String value1);

  /// No description provided for @priceUpdated.
  ///
  /// In en, this message translates to:
  /// **'Price updated.'**
  String get priceUpdated;

  /// No description provided for @lensPriceS.
  ///
  /// In en, this message translates to:
  /// **'Lens price (S/)'**
  String get lensPriceS;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @preparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing...'**
  String get preparing;

  /// No description provided for @prepareAnotherQuotation.
  ///
  /// In en, this message translates to:
  /// **'Prepare another quotation'**
  String get prepareAnotherQuotation;

  /// No description provided for @firstTimeSlot.
  ///
  /// In en, this message translates to:
  /// **'First time slot: {value1}'**
  String firstTimeSlot(String value1);

  /// No description provided for @prism.
  ///
  /// In en, this message translates to:
  /// **'Prism'**
  String get prism;

  /// No description provided for @privacyAndSecurity.
  ///
  /// In en, this message translates to:
  /// **'Privacy and security'**
  String get privacyAndSecurity;

  /// No description provided for @tryOnVirtually.
  ///
  /// In en, this message translates to:
  /// **'Try on virtually'**
  String get tryOnVirtually;

  /// No description provided for @lensProductionProgress.
  ///
  /// In en, this message translates to:
  /// **'Lens production progress'**
  String get lensProductionProgress;

  /// No description provided for @production.
  ///
  /// In en, this message translates to:
  /// **'Production'**
  String get production;

  /// No description provided for @productionAndDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Production and deliveries'**
  String get productionAndDeliveries;

  /// No description provided for @products.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get products;

  /// No description provided for @professional.
  ///
  /// In en, this message translates to:
  /// **'Professional'**
  String get professional;

  /// No description provided for @supplier.
  ///
  /// In en, this message translates to:
  /// **'Supplier'**
  String get supplier;

  /// No description provided for @supplierRegistered.
  ///
  /// In en, this message translates to:
  /// **'Supplier {value1} registered.'**
  String supplierRegistered(String value1);

  /// No description provided for @suppliers.
  ///
  /// In en, this message translates to:
  /// **'Suppliers'**
  String get suppliers;

  /// No description provided for @tryYourGlassesOnFromHome.
  ///
  /// In en, this message translates to:
  /// **'Try your glasses on from home'**
  String get tryYourGlassesOnFromHome;

  /// No description provided for @virtualTryOn2.
  ///
  /// In en, this message translates to:
  /// **'Virtual try-on'**
  String get virtualTryOn2;

  /// No description provided for @tryNow.
  ///
  /// In en, this message translates to:
  /// **'Try now'**
  String get tryNow;

  /// No description provided for @nextConsultation.
  ///
  /// In en, this message translates to:
  /// **'Next consultation'**
  String get nextConsultation;

  /// No description provided for @nextAppointment.
  ///
  /// In en, this message translates to:
  /// **'Next appointment'**
  String get nextAppointment;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcoming;

  /// No description provided for @nextFollowUpRecommendedIn9Months.
  ///
  /// In en, this message translates to:
  /// **'Next follow-up recommended in 9 months'**
  String get nextFollowUpRecommendedIn9Months;

  /// No description provided for @bookingSent.
  ///
  /// In en, this message translates to:
  /// **'BOOKING SENT'**
  String get bookingSent;

  /// No description provided for @pickupAt.
  ///
  /// In en, this message translates to:
  /// **'PICKUP AT'**
  String get pickupAt;

  /// No description provided for @prescription.
  ///
  /// In en, this message translates to:
  /// **'Prescription'**
  String get prescription;

  /// No description provided for @previousPrescription.
  ///
  /// In en, this message translates to:
  /// **'Previous prescription'**
  String get previousPrescription;

  /// No description provided for @prescriptionFrom.
  ///
  /// In en, this message translates to:
  /// **'Prescription from {value1}'**
  String prescriptionFrom(String value1);

  /// No description provided for @prescriptionIssuedAtTheOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Prescription issued at the optical store'**
  String get prescriptionIssuedAtTheOpticalStore;

  /// No description provided for @currentPrescription.
  ///
  /// In en, this message translates to:
  /// **'Current prescription'**
  String get currentPrescription;

  /// No description provided for @opticalPrescription.
  ///
  /// In en, this message translates to:
  /// **'Optical prescription'**
  String get opticalPrescription;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get reject;

  /// No description provided for @youReceive100PointsOnYourBirthdayYour.
  ///
  /// In en, this message translates to:
  /// **'You receive 100 points on your birthday. Your balance appears in My Profile.'**
  String get youReceive100PointsOnYourBirthdayYour;

  /// No description provided for @youWillReceiveAReminder24HoursBefore.
  ///
  /// In en, this message translates to:
  /// **'You will receive a reminder 24 hours before your appointment.'**
  String get youWillReceiveAReminder24HoursBefore;

  /// No description provided for @reminderEnabled.
  ///
  /// In en, this message translates to:
  /// **'Reminder enabled'**
  String get reminderEnabled;

  /// No description provided for @registeredInOptiflow.
  ///
  /// In en, this message translates to:
  /// **'Registered in OptiFlow'**
  String get registeredInOptiflow;

  /// No description provided for @registered.
  ///
  /// In en, this message translates to:
  /// **'Registered · {value1}'**
  String registered(String value1);

  /// No description provided for @registering.
  ///
  /// In en, this message translates to:
  /// **'Registering...'**
  String get registering;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @recordDeliveryToThePatient.
  ///
  /// In en, this message translates to:
  /// **'Record delivery to the patient'**
  String get recordDeliveryToThePatient;

  /// No description provided for @recordExamination.
  ///
  /// In en, this message translates to:
  /// **'Record examination'**
  String get recordExamination;

  /// No description provided for @registerFrame.
  ///
  /// In en, this message translates to:
  /// **'Register frame'**
  String get registerFrame;

  /// No description provided for @registerSupplier.
  ///
  /// In en, this message translates to:
  /// **'Register supplier'**
  String get registerSupplier;

  /// No description provided for @recordReplenishment.
  ///
  /// In en, this message translates to:
  /// **'Record replenishment'**
  String get recordReplenishment;

  /// No description provided for @recordSale.
  ///
  /// In en, this message translates to:
  /// **'Record sale'**
  String get recordSale;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @quickPatientRegistration.
  ///
  /// In en, this message translates to:
  /// **'Quick patient registration'**
  String get quickPatientRegistration;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @retryAppointmentClosure.
  ///
  /// In en, this message translates to:
  /// **'Retry appointment closure'**
  String get retryAppointmentClosure;

  /// No description provided for @replenish.
  ///
  /// In en, this message translates to:
  /// **'Replenish'**
  String get replenish;

  /// No description provided for @report.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get report;

  /// No description provided for @reportDelay.
  ///
  /// In en, this message translates to:
  /// **'Report delay'**
  String get reportDelay;

  /// No description provided for @reportSaved.
  ///
  /// In en, this message translates to:
  /// **'Report saved.'**
  String get reportSaved;

  /// No description provided for @reports.
  ///
  /// In en, this message translates to:
  /// **'Reports'**
  String get reports;

  /// No description provided for @supplierReplenishment.
  ///
  /// In en, this message translates to:
  /// **'Supplier replenishment'**
  String get supplierReplenishment;

  /// No description provided for @stockReplenishment.
  ///
  /// In en, this message translates to:
  /// **'Stock replenishment'**
  String get stockReplenishment;

  /// No description provided for @replenishmentRecorded.
  ///
  /// In en, this message translates to:
  /// **'Replenishment recorded'**
  String get replenishmentRecorded;

  /// No description provided for @rescheduleAppointment.
  ///
  /// In en, this message translates to:
  /// **'Reschedule appointment'**
  String get rescheduleAppointment;

  /// No description provided for @rescheduleAppointment2.
  ///
  /// In en, this message translates to:
  /// **'Reschedule appointment'**
  String get rescheduleAppointment2;

  /// No description provided for @needsAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get needsAttention;

  /// No description provided for @appointmentBooking.
  ///
  /// In en, this message translates to:
  /// **'Appointment booking'**
  String get appointmentBooking;

  /// No description provided for @bookYourEyeExamination.
  ///
  /// In en, this message translates to:
  /// **'Book your eye examination'**
  String get bookYourEyeExamination;

  /// No description provided for @booked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get booked;

  /// No description provided for @bookAppointment.
  ///
  /// In en, this message translates to:
  /// **'Book appointment'**
  String get bookAppointment;

  /// No description provided for @weWillBookTheNewTimeSlotAnd.
  ///
  /// In en, this message translates to:
  /// **'We will book the new time slot and then cancel the previous appointment.'**
  String get weWillBookTheNewTimeSlotAnd;

  /// No description provided for @youBookTheTimeSlotTheOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'You book the time slot; the optical store reviews your needs and confirms the appropriate service.'**
  String get youBookTheTimeSlotTheOpticalStore;

  /// No description provided for @youRatedOutOf5Stars.
  ///
  /// In en, this message translates to:
  /// **'You rated {value1} out of 5 stars'**
  String youRatedOutOf5Stars(String value1);

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'Results'**
  String get results;

  /// No description provided for @nearbyResults.
  ///
  /// In en, this message translates to:
  /// **'Nearby results'**
  String get nearbyResults;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get pickup;

  /// No description provided for @pickups.
  ///
  /// In en, this message translates to:
  /// **'Pickups'**
  String get pickups;

  /// No description provided for @delayReportedThePatientWasNotified.
  ///
  /// In en, this message translates to:
  /// **'Delay reported; the patient was notified.'**
  String get delayReportedThePatientWasNotified;

  /// No description provided for @delay.
  ///
  /// In en, this message translates to:
  /// **'Delay: {value1}'**
  String delay(String value1);

  /// No description provided for @checkTheTimes.
  ///
  /// In en, this message translates to:
  /// **'Check the times.'**
  String get checkTheTimes;

  /// No description provided for @checkTheProductPricesAndDescriptions.
  ///
  /// In en, this message translates to:
  /// **'Check the product prices and descriptions.'**
  String get checkTheProductPricesAndDescriptions;

  /// No description provided for @role.
  ///
  /// In en, this message translates to:
  /// **'Role: {value1}'**
  String role(String value1);

  /// No description provided for @faceDetected.
  ///
  /// In en, this message translates to:
  /// **'Face detected'**
  String get faceDetected;

  /// No description provided for @stockAt.
  ///
  /// In en, this message translates to:
  /// **'STOCK AT {value1}'**
  String stockAt(String value1);

  /// No description provided for @room1.
  ///
  /// In en, this message translates to:
  /// **'Room 1'**
  String get room1;

  /// No description provided for @stockOut.
  ///
  /// In en, this message translates to:
  /// **'Stock out'**
  String get stockOut;

  /// No description provided for @timeSlotsWereOpened.
  ///
  /// In en, this message translates to:
  /// **'{value1} time slots were opened.'**
  String timeSlotsWereOpened(String value1);

  /// No description provided for @timeSlotsWillBeOpened.
  ///
  /// In en, this message translates to:
  /// **'{value1} time slots will be opened.'**
  String timeSlotsWillBeOpened(String value1);

  /// No description provided for @theReceiptWasIssuedAndTheWorkOrder.
  ///
  /// In en, this message translates to:
  /// **'The receipt was issued and the work order was created.'**
  String get theReceiptWasIssuedAndTheWorkOrder;

  /// No description provided for @setDuringTheFirstReplenishment.
  ///
  /// In en, this message translates to:
  /// **'Set during the first replenishment'**
  String get setDuringTheFirstReplenishment;

  /// No description provided for @yourTimeSlotAtWillBecomeAvailableIf.
  ///
  /// In en, this message translates to:
  /// **'Your time slot at {value1} will become available. If you need it later, you will have to book again.'**
  String yourTimeSlotAtWillBecomeAvailableIf(String value1);

  /// No description provided for @upToUnitsCanBeAdded.
  ///
  /// In en, this message translates to:
  /// **'Up to {value1} units can be added.'**
  String upToUnitsCanBeAdded(String value1);

  /// No description provided for @wasRegisteredAs.
  ///
  /// In en, this message translates to:
  /// **'{value1} was registered as {value2}.'**
  String wasRegisteredAs(String value1, String value2);

  /// No description provided for @theLatestPrescriptionIsUsed.
  ///
  /// In en, this message translates to:
  /// **'The latest prescription is used.'**
  String get theLatestPrescriptionIsUsed;

  /// No description provided for @tracking.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get tracking;

  /// No description provided for @chooseWhereYouWouldLikeToBeSeen.
  ///
  /// In en, this message translates to:
  /// **'Choose where you would like to be seen.'**
  String get chooseWhereYouWouldLikeToBeSeen;

  /// No description provided for @selectTime.
  ///
  /// In en, this message translates to:
  /// **'Select time'**
  String get selectTime;

  /// No description provided for @selectAppointment.
  ///
  /// In en, this message translates to:
  /// **'Select appointment'**
  String get selectAppointment;

  /// No description provided for @selectATimeSlot.
  ///
  /// In en, this message translates to:
  /// **'Select a time slot'**
  String get selectATimeSlot;

  /// No description provided for @selectAnAvailableTimeSlotToContinue.
  ///
  /// In en, this message translates to:
  /// **'Select an available time slot to continue.'**
  String get selectAnAvailableTimeSlotToContinue;

  /// No description provided for @selectADate.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get selectADate;

  /// No description provided for @selectAFrameToSeeWhichNearbyOptical.
  ///
  /// In en, this message translates to:
  /// **'Select a frame to see which nearby optical stores have it.'**
  String get selectAFrameToSeeWhichNearbyOptical;

  /// No description provided for @selectAnOpticalStoreAndATimeSlot.
  ///
  /// In en, this message translates to:
  /// **'Select an optical store and a time slot.'**
  String get selectAnOpticalStoreAndATimeSlot;

  /// No description provided for @previousWeek.
  ///
  /// In en, this message translates to:
  /// **'Previous week'**
  String get previousWeek;

  /// No description provided for @nextWeek.
  ///
  /// In en, this message translates to:
  /// **'Next week'**
  String get nextWeek;

  /// No description provided for @separateItemsWithCommasLeaveAnythingThatDoes.
  ///
  /// In en, this message translates to:
  /// **'Separate items with commas. Leave anything that does not apply blank.'**
  String get separateItemsWithCommasLeaveAnythingThatDoes;

  /// No description provided for @thisWillBeTheirTemporaryPassword.
  ///
  /// In en, this message translates to:
  /// **'This will be their temporary password'**
  String get thisWillBeTheirTemporaryPassword;

  /// No description provided for @ifYouShareYourPhoneSignOutFrom.
  ///
  /// In en, this message translates to:
  /// **'If you share your phone, sign out from My Profile.'**
  String get ifYouShareYourPhoneSignOutFrom;

  /// No description provided for @nextAppointments.
  ///
  /// In en, this message translates to:
  /// **'Next appointments'**
  String get nextAppointments;

  /// No description provided for @noAlertsYet.
  ///
  /// In en, this message translates to:
  /// **'No alerts yet'**
  String get noAlertsYet;

  /// No description provided for @noAlertsYet2.
  ///
  /// In en, this message translates to:
  /// **'No alerts yet.'**
  String get noAlertsYet2;

  /// No description provided for @unassigned.
  ///
  /// In en, this message translates to:
  /// **'Unassigned'**
  String get unassigned;

  /// No description provided for @offlineDataUpdatedOn.
  ///
  /// In en, this message translates to:
  /// **'Offline · data updated on {value1}'**
  String offlineDataUpdatedOn(String value1);

  /// No description provided for @noContactDetails.
  ///
  /// In en, this message translates to:
  /// **'No contact details'**
  String get noContactDetails;

  /// No description provided for @noRecordedFollowUps.
  ///
  /// In en, this message translates to:
  /// **'No recorded follow-ups'**
  String get noRecordedFollowUps;

  /// No description provided for @noDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get noDate;

  /// No description provided for @noPhoto.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get noPhoto;

  /// No description provided for @noLenses.
  ///
  /// In en, this message translates to:
  /// **'No lenses'**
  String get noLenses;

  /// No description provided for @noMovementsInThisPeriod.
  ///
  /// In en, this message translates to:
  /// **'No movements in this period.'**
  String get noMovementsInThisPeriod;

  /// No description provided for @noNotes.
  ///
  /// In en, this message translates to:
  /// **'No notes'**
  String get noNotes;

  /// No description provided for @noNotes2.
  ///
  /// In en, this message translates to:
  /// **'No notes.'**
  String get noNotes2;

  /// No description provided for @noProducts.
  ///
  /// In en, this message translates to:
  /// **'No products'**
  String get noProducts;

  /// No description provided for @noSuppliers.
  ///
  /// In en, this message translates to:
  /// **'No suppliers'**
  String get noSuppliers;

  /// No description provided for @noPrescriptions.
  ///
  /// In en, this message translates to:
  /// **'None yet'**
  String get noPrescriptions;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get outOfStock;

  /// No description provided for @outOfStockAtThisOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Out of stock at this optical store'**
  String get outOfStockAtThisOpticalStore;

  /// No description provided for @outOfStockAtYourOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Out of stock at your optical store'**
  String get outOfStockAtYourOpticalStore;

  /// No description provided for @currentlyOutOfStock.
  ///
  /// In en, this message translates to:
  /// **'Currently out of stock'**
  String get currentlyOutOfStock;

  /// No description provided for @noAvailableTimeSlots.
  ///
  /// In en, this message translates to:
  /// **'No available time slots'**
  String get noAvailableTimeSlots;

  /// No description provided for @noVisits.
  ///
  /// In en, this message translates to:
  /// **'No visits'**
  String get noVisits;

  /// No description provided for @onlyTheAdministratorWithAnAssignedOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Only the administrator with an assigned optical store can record stock entries.'**
  String get onlyTheAdministratorWithAnAssignedOpticalStore;

  /// No description provided for @currentStock.
  ///
  /// In en, this message translates to:
  /// **'Current stock'**
  String get currentStock;

  /// No description provided for @currentStockUnits.
  ///
  /// In en, this message translates to:
  /// **'Current stock: {value1} units'**
  String currentStockUnits(String value1);

  /// No description provided for @lowStock.
  ///
  /// In en, this message translates to:
  /// **'Low stock'**
  String get lowStock;

  /// No description provided for @criticalStock.
  ///
  /// In en, this message translates to:
  /// **'Critical stock'**
  String get criticalStock;

  /// No description provided for @criticalStockAndOrders.
  ///
  /// In en, this message translates to:
  /// **'Critical stock and orders'**
  String get criticalStockAndOrders;

  /// No description provided for @initialStockAtYourOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Initial stock at your optical store'**
  String get initialStockAtYourOpticalStore;

  /// No description provided for @minimumStock.
  ///
  /// In en, this message translates to:
  /// **'Minimum stock'**
  String get minimumStock;

  /// No description provided for @resultingStockUnits.
  ///
  /// In en, this message translates to:
  /// **'Resulting stock: {value1} units'**
  String resultingStockUnits(String value1);

  /// No description provided for @unconfirmedStock.
  ///
  /// In en, this message translates to:
  /// **'Unconfirmed stock: {value1}'**
  String unconfirmedStock(String value1);

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @branch.
  ///
  /// In en, this message translates to:
  /// **'Branch'**
  String get branch;

  /// No description provided for @sat.
  ///
  /// In en, this message translates to:
  /// **'SAT'**
  String get sat;

  /// No description provided for @yesCancel.
  ///
  /// In en, this message translates to:
  /// **'Yes, cancel'**
  String get yesCancel;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'PHONE'**
  String get phone;

  /// No description provided for @opticalStoreWorkshop.
  ///
  /// In en, this message translates to:
  /// **'Optical store workshop'**
  String get opticalStoreWorkshop;

  /// No description provided for @afternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get afternoon;

  /// No description provided for @card.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get card;

  /// No description provided for @weWillNotifyYou24HoursInAdvance.
  ///
  /// In en, this message translates to:
  /// **'We will notify you 24 hours in advance.'**
  String get weWillNotifyYou24HoursInAdvance;

  /// No description provided for @weLookForwardToSeeingYouArrive10.
  ///
  /// In en, this message translates to:
  /// **'We look forward to seeing you. Arrive 10 minutes before your appointment.'**
  String get weLookForwardToSeeingYouArrive10;

  /// No description provided for @phone2.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone2;

  /// No description provided for @mobilePhone.
  ///
  /// In en, this message translates to:
  /// **'Mobile phone'**
  String get mobilePhone;

  /// No description provided for @averageSale.
  ///
  /// In en, this message translates to:
  /// **'Average sale {value1}'**
  String averageSale(String value1);

  /// No description provided for @recommendedFrameType.
  ///
  /// In en, this message translates to:
  /// **'Recommended frame type'**
  String get recommendedFrameType;

  /// No description provided for @tapHereToAllowCameraAccessOrEnable.
  ///
  /// In en, this message translates to:
  /// **'Tap here to allow camera access (or enable it in Settings).'**
  String get tapHereToAllowCameraAccessOrEnable;

  /// No description provided for @tapHereToAllowCameraAccessOrEnable2.
  ///
  /// In en, this message translates to:
  /// **'Tap here to allow camera access (or enable it in Settings).\nYou can also enter the SKU below.'**
  String get tapHereToAllowCameraAccessOrEnable2;

  /// No description provided for @tapToRespond.
  ///
  /// In en, this message translates to:
  /// **'Tap to respond'**
  String get tapToRespond;

  /// No description provided for @tapToViewOpticalStores.
  ///
  /// In en, this message translates to:
  /// **'Tap to view optical stores.'**
  String get tapToViewOpticalStores;

  /// No description provided for @tapAPinToViewTheOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Tap a pin to view the optical store'**
  String get tapAPinToViewTheOpticalStore;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @noPatientsHaveBeenRegisteredYet.
  ///
  /// In en, this message translates to:
  /// **'No patients have been registered yet.'**
  String get noPatientsHaveBeenRegisteredYet;

  /// No description provided for @thereAreNoSuppliersYet.
  ///
  /// In en, this message translates to:
  /// **'There are no suppliers yet.'**
  String get thereAreNoSuppliersYet;

  /// No description provided for @everythingIsReadyToGetStarted.
  ///
  /// In en, this message translates to:
  /// **'Everything is ready to get started.'**
  String get everythingIsReadyToGetStarted;

  /// No description provided for @all2.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all2;

  /// No description provided for @all3.
  ///
  /// In en, this message translates to:
  /// **'All ({value1})'**
  String all3(String value1);

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @totalPatients.
  ///
  /// In en, this message translates to:
  /// **'Total patients'**
  String get totalPatients;

  /// No description provided for @workingOnYourLenses.
  ///
  /// In en, this message translates to:
  /// **'Working on your lenses'**
  String get workingOnYourLenses;

  /// No description provided for @treatment.
  ///
  /// In en, this message translates to:
  /// **'Treatment'**
  String get treatment;

  /// No description provided for @treatments.
  ///
  /// In en, this message translates to:
  /// **'Treatments'**
  String get treatments;

  /// No description provided for @yourAccess.
  ///
  /// In en, this message translates to:
  /// **'Your access'**
  String get yourAccess;

  /// No description provided for @yourPasswordIsStoredEncryptedNeitherTheOptiflow.
  ///
  /// In en, this message translates to:
  /// **'Your password is stored encrypted. Neither the OptiFlow team nor the optical store can see it.'**
  String get yourPasswordIsStoredEncryptedNeitherTheOptiflow;

  /// No description provided for @yourAccount.
  ///
  /// In en, this message translates to:
  /// **'Your account'**
  String get yourAccount;

  /// No description provided for @yourAccountCannotRegisterPatients.
  ///
  /// In en, this message translates to:
  /// **'Your account cannot register patients.'**
  String get yourAccountCannotRegisterPatients;

  /// No description provided for @yourAccountDoesNotHavePermissionToPerform.
  ///
  /// In en, this message translates to:
  /// **'Your account does not have permission to perform this action.'**
  String get yourAccountDoesNotHavePermissionToPerform;

  /// No description provided for @yourAccountHasNoAssignedOpticalStoreFor.
  ///
  /// In en, this message translates to:
  /// **'Your account has no assigned optical store for stock queries.'**
  String get yourAccountHasNoAssignedOpticalStoreFor;

  /// No description provided for @yourAccountHasNoAssignedOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Your account has no assigned optical store.'**
  String get yourAccountHasNoAssignedOpticalStore;

  /// No description provided for @yourAccountHasNoAssignedOpticalStoreAsk.
  ///
  /// In en, this message translates to:
  /// **'Your account has no assigned optical store. Ask the administrator to assign one.'**
  String get yourAccountHasNoAssignedOpticalStoreAsk;

  /// No description provided for @onlyYouAndAuthorizedOpticalStoreStaffCan.
  ///
  /// In en, this message translates to:
  /// **'Only you and authorized optical store staff can view your clinical history and prescriptions.'**
  String get onlyYouAndAuthorizedOpticalStoreStaffCan;

  /// No description provided for @yourTimeSlotWasBooked.
  ///
  /// In en, this message translates to:
  /// **'Your time slot was booked'**
  String get yourTimeSlotWasBooked;

  /// No description provided for @yourWorkdayAtAGlance.
  ///
  /// In en, this message translates to:
  /// **'Your workday at a glance'**
  String get yourWorkdayAtAGlance;

  /// No description provided for @yourFirstAndLastName.
  ///
  /// In en, this message translates to:
  /// **'Your first and last name'**
  String get yourFirstAndLastName;

  /// No description provided for @yourOpinionHelpsOtherPatientsChooseAnOptical.
  ///
  /// In en, this message translates to:
  /// **'Your opinion helps other patients choose an optical store.'**
  String get yourOpinionHelpsOtherPatientsChooseAnOptical;

  /// No description provided for @yourOrderIsDelayed.
  ///
  /// In en, this message translates to:
  /// **'Your order is delayed: {value1}'**
  String yourOrderIsDelayed(String value1);

  /// No description provided for @yourLatestPrescription.
  ///
  /// In en, this message translates to:
  /// **'Your latest prescription'**
  String get yourLatestPrescription;

  /// No description provided for @yourSessionExpiresAfter24HoursYouWill.
  ///
  /// In en, this message translates to:
  /// **'Your session expires after 24 hours. You will then need to sign in again.'**
  String get yourSessionExpiresAfter24HoursYouWill;

  /// No description provided for @yourSessionExpiredSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Your session expired. Sign in again.'**
  String get yourSessionExpiredSignInAgain;

  /// No description provided for @yourOpticalStoreAlwaysNearby.
  ///
  /// In en, this message translates to:
  /// **'Your optical store, always nearby'**
  String get yourOpticalStoreAlwaysNearby;

  /// No description provided for @yourLastPaymentWasDeclinedYouCanTry.
  ///
  /// In en, this message translates to:
  /// **'Your last payment was declined. You can try again.'**
  String get yourLastPaymentWasDeclinedYouCanTry;

  /// No description provided for @timeSlotsForThatDay.
  ///
  /// In en, this message translates to:
  /// **'Time slots for that day · {value1}'**
  String timeSlotsForThatDay(String value1);

  /// No description provided for @availableSlotsAtYourOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Available slots at your optical store'**
  String get availableSlotsAtYourOpticalStore;

  /// No description provided for @yourHealthData.
  ///
  /// In en, this message translates to:
  /// **'Your health data'**
  String get yourHealthData;

  /// No description provided for @yourHealthDataIsStoredSecurely.
  ///
  /// In en, this message translates to:
  /// **'Your health data is stored securely.'**
  String get yourHealthDataIsStoredSecurely;

  /// No description provided for @yourLensesAreInProgress.
  ///
  /// In en, this message translates to:
  /// **'Your lenses are in progress'**
  String get yourLensesAreInProgress;

  /// No description provided for @yourLensesAreReadyForPickup.
  ///
  /// In en, this message translates to:
  /// **'Your lenses are ready for pickup'**
  String get yourLensesAreReadyForPickup;

  /// No description provided for @yourLensesWereDelivered.
  ///
  /// In en, this message translates to:
  /// **'Your lenses were delivered'**
  String get yourLensesWereDelivered;

  /// No description provided for @technician.
  ///
  /// In en, this message translates to:
  /// **'Technician'**
  String get technician;

  /// No description provided for @technicianAssigned.
  ///
  /// In en, this message translates to:
  /// **'Technician assigned.'**
  String get technicianAssigned;

  /// No description provided for @laboratoryTechnician.
  ///
  /// In en, this message translates to:
  /// **'Laboratory technician'**
  String get laboratoryTechnician;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @termsAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Terms and privacy'**
  String get termsAndPrivacy;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @locationToShowNearbyOpticalStoresOnThe.
  ///
  /// In en, this message translates to:
  /// **'Location: to show nearby optical stores on the map. You can decline and still search for optical stores.'**
  String get locationToShowNearbyOpticalStoresOnThe;

  /// No description provided for @units.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get units;

  /// No description provided for @unitsAtYourOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'Units at your optical store'**
  String get unitsAtYourOpticalStore;

  /// No description provided for @unitsBeingAdded.
  ///
  /// In en, this message translates to:
  /// **'Units being added'**
  String get unitsBeingAdded;

  /// No description provided for @unitsSold.
  ///
  /// In en, this message translates to:
  /// **'Units sold'**
  String get unitsSold;

  /// No description provided for @useOurArCameraToSeeHowThey.
  ///
  /// In en, this message translates to:
  /// **'Use our AR camera to see how they look on you'**
  String get useOurArCameraToSeeHowThey;

  /// No description provided for @sale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get sale;

  /// No description provided for @sale2.
  ///
  /// In en, this message translates to:
  /// **'Sale #{value1}'**
  String sale2(String value1);

  /// No description provided for @saleConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Sale confirmed'**
  String get saleConfirmed;

  /// No description provided for @saleRecorded.
  ///
  /// In en, this message translates to:
  /// **'Sale recorded'**
  String get saleRecorded;

  /// No description provided for @paidSales.
  ///
  /// In en, this message translates to:
  /// **'Paid sales'**
  String get paidSales;

  /// No description provided for @salesAwaitingClosure.
  ///
  /// In en, this message translates to:
  /// **'Sales awaiting closure'**
  String get salesAwaitingClosure;

  /// No description provided for @salesAndPayments.
  ///
  /// In en, this message translates to:
  /// **'Sales and payments'**
  String get salesAndPayments;

  /// No description provided for @thisMonthSSalesProductionAndInventory.
  ///
  /// In en, this message translates to:
  /// **'This month\'s sales, production and inventory'**
  String get thisMonthSSalesProductionAndInventory;

  /// No description provided for @viewAgenda.
  ///
  /// In en, this message translates to:
  /// **'View agenda'**
  String get viewAgenda;

  /// No description provided for @viewPatientRecord.
  ///
  /// In en, this message translates to:
  /// **'View patient record'**
  String get viewPatientRecord;

  /// No description provided for @viewMap.
  ///
  /// In en, this message translates to:
  /// **'View map'**
  String get viewMap;

  /// No description provided for @viewMyAppointments.
  ///
  /// In en, this message translates to:
  /// **'View my appointments'**
  String get viewMyAppointments;

  /// No description provided for @viewWorkOrder.
  ///
  /// In en, this message translates to:
  /// **'View work order'**
  String get viewWorkOrder;

  /// No description provided for @viewOrders.
  ///
  /// In en, this message translates to:
  /// **'View orders'**
  String get viewOrders;

  /// No description provided for @viewProduct.
  ///
  /// In en, this message translates to:
  /// **'View product'**
  String get viewProduct;

  /// No description provided for @viewStock.
  ///
  /// In en, this message translates to:
  /// **'View stock'**
  String get viewStock;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @viewAll2.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll2;

  /// No description provided for @viewSale.
  ///
  /// In en, this message translates to:
  /// **'View sale'**
  String get viewSale;

  /// No description provided for @viewOpticalStoresWithAvailability.
  ///
  /// In en, this message translates to:
  /// **'View optical stores with availability'**
  String get viewOpticalStoresWithAvailability;

  /// No description provided for @backToMedicalHistory.
  ///
  /// In en, this message translates to:
  /// **'Back to medical history'**
  String get backToMedicalHistory;

  /// No description provided for @reload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get reload;

  /// No description provided for @reloadRecord.
  ///
  /// In en, this message translates to:
  /// **'Reload record'**
  String get reloadRecord;

  /// No description provided for @backToToday.
  ///
  /// In en, this message translates to:
  /// **'Back to today'**
  String get backToToday;

  /// No description provided for @backToAgenda.
  ///
  /// In en, this message translates to:
  /// **'Back to agenda'**
  String get backToAgenda;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @thereAreAlreadyOpenTimeSlotsInThat.
  ///
  /// In en, this message translates to:
  /// **'There are already open time slots in that range. Choose another time.'**
  String get thereAreAlreadyOpenTimeSlotsInThat;

  /// No description provided for @yape.
  ///
  /// In en, this message translates to:
  /// **'Yape'**
  String get yape;

  /// No description provided for @nearYou.
  ///
  /// In en, this message translates to:
  /// **'near you'**
  String get nearYou;

  /// No description provided for @framesFacesConsecutiveFailures.
  ///
  /// In en, this message translates to:
  /// **'frames: {value1} · faces: {value2} · consecutive failures: {value3}\n{value4}\n'**
  String framesFacesConsecutiveFailures(
      String value1, String value2, String value3, String value4);

  /// No description provided for @onTheMap.
  ///
  /// In en, this message translates to:
  /// **'on the map'**
  String get onTheMap;

  /// No description provided for @modelsOutOfStockHere.
  ///
  /// In en, this message translates to:
  /// **'models out of stock here'**
  String get modelsOutOfStockHere;

  /// No description provided for @fixedAmount.
  ///
  /// In en, this message translates to:
  /// **'fixed amount'**
  String get fixedAmount;

  /// No description provided for @framesBelowTheMinimum.
  ///
  /// In en, this message translates to:
  /// **'frames below the minimum'**
  String get framesBelowTheMinimum;

  /// No description provided for @toBeConfirmed2.
  ///
  /// In en, this message translates to:
  /// **'to be confirmed'**
  String get toBeConfirmed2;

  /// No description provided for @noDate2.
  ///
  /// In en, this message translates to:
  /// **'no date'**
  String get noDate2;

  /// No description provided for @isNowThisTakesEffectAtTheirNext.
  ///
  /// In en, this message translates to:
  /// **'{value1} is now {value2}; this takes effect at their next sign-in.'**
  String isNowThisTakesEffectAtTheirNext(String value1, String value2);

  /// No description provided for @alertsNeedAttention.
  ///
  /// In en, this message translates to:
  /// **'{value1} alerts need attention'**
  String alertsNeedAttention(String value1);

  /// No description provided for @delayed2.
  ///
  /// In en, this message translates to:
  /// **'{value1} delayed'**
  String delayed2(String value1);

  /// No description provided for @consultationsCompletedInTheWaitingRoom.
  ///
  /// In en, this message translates to:
  /// **'{value1} consultations completed · {value2} in the waiting room'**
  String consultationsCompletedInTheWaitingRoom(String value1, String value2);

  /// No description provided for @stockProduction.
  ///
  /// In en, this message translates to:
  /// **'{value1} stock · {value2} production'**
  String stockProduction(String value1, String value2);

  /// No description provided for @onTheWay.
  ///
  /// In en, this message translates to:
  /// **'{value1} on the way'**
  String onTheWay(String value1);

  /// No description provided for @atThisOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'{value1} at this optical store'**
  String atThisOpticalStore(String value1);

  /// No description provided for @modelsInTheChainSCatalog.
  ///
  /// In en, this message translates to:
  /// **'{value1} models in the chain\'s catalog.'**
  String modelsInTheChainSCatalog(String value1);

  /// No description provided for @ordersAreWaitingForPickup.
  ///
  /// In en, this message translates to:
  /// **'{value1} orders are waiting for pickup.'**
  String ordersAreWaitingForPickup(String value1);

  /// No description provided for @awaitingConsultation.
  ///
  /// In en, this message translates to:
  /// **'{value1} awaiting consultation'**
  String awaitingConsultation(String value1);

  /// No description provided for @awaitingDelivery.
  ///
  /// In en, this message translates to:
  /// **'{value1} awaiting delivery'**
  String awaitingDelivery(String value1);

  /// No description provided for @toReplenish.
  ///
  /// In en, this message translates to:
  /// **'{value1} to replenish'**
  String toReplenish(String value1);

  /// No description provided for @canSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'{value1} can sign in again.'**
  String canSignInAgain(String value1);

  /// No description provided for @prescriptionsAvailable.
  ///
  /// In en, this message translates to:
  /// **'{value1} prescriptions available'**
  String prescriptionsAvailable(String value1);

  /// No description provided for @hasMinimum.
  ///
  /// In en, this message translates to:
  /// **'{value1} has {value2} {value3} (minimum {value4}).'**
  String hasMinimum(String value1, String value2, String value3, String value4);

  /// No description provided for @unitsAboveTheMinimum.
  ///
  /// In en, this message translates to:
  /// **'{value1} units above the minimum'**
  String unitsAboveTheMinimum(String value1);

  /// No description provided for @unitsAvailable.
  ///
  /// In en, this message translates to:
  /// **'{value1} units available'**
  String unitsAvailable(String value1);

  /// No description provided for @canNoLongerSignIn.
  ///
  /// In en, this message translates to:
  /// **'{value1} can no longer sign in.'**
  String canNoLongerSignIn(String value1);

  /// No description provided for @appointmentAtTheOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'{value1} · Appointment at the optical store'**
  String appointmentAtTheOpticalStore(String value1);

  /// No description provided for @arCamera.
  ///
  /// In en, this message translates to:
  /// **'{value1} · AR Camera'**
  String arCamera(String value1);

  /// No description provided for @eyeExamination2.
  ///
  /// In en, this message translates to:
  /// **'{value1} · Eye examination'**
  String eyeExamination2(String value1);

  /// No description provided for @opticalStores.
  ///
  /// In en, this message translates to:
  /// **'{value1} optical stores {value2}'**
  String opticalStores(String value1, String value2);

  /// No description provided for @thankYouForYourRating.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your rating!'**
  String get thankYouForYourRating;

  /// No description provided for @openstreetmapContributors.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap contributors'**
  String get openstreetmapContributors;

  /// No description provided for @cancelThisAppointment.
  ///
  /// In en, this message translates to:
  /// **'Cancel this appointment?'**
  String get cancelThisAppointment;

  /// No description provided for @howDoIChangeMyDetails.
  ///
  /// In en, this message translates to:
  /// **'How do I change my details?'**
  String get howDoIChangeMyDetails;

  /// No description provided for @howDoICancelOrRescheduleAnAppointment.
  ///
  /// In en, this message translates to:
  /// **'How do I cancel or reschedule an appointment?'**
  String get howDoICancelOrRescheduleAnAppointment;

  /// No description provided for @howDoIPay.
  ///
  /// In en, this message translates to:
  /// **'How do I pay?'**
  String get howDoIPay;

  /// No description provided for @howDoIBookAnAppointment.
  ///
  /// In en, this message translates to:
  /// **'How do I book an appointment?'**
  String get howDoIBookAnAppointment;

  /// No description provided for @howDoIKnowWhenMyGlassesAre.
  ///
  /// In en, this message translates to:
  /// **'How do I know when my glasses are ready?'**
  String get howDoIKnowWhenMyGlassesAre;

  /// No description provided for @howWasYourExperienceAt.
  ///
  /// In en, this message translates to:
  /// **'How was your experience at {value1}?'**
  String howWasYourExperienceAt(String value1);

  /// No description provided for @whereCanIFindMyPrescription.
  ///
  /// In en, this message translates to:
  /// **'Where can I find my prescription?'**
  String get whereCanIFindMyPrescription;

  /// No description provided for @needHelp.
  ///
  /// In en, this message translates to:
  /// **'Need help?'**
  String get needHelp;

  /// No description provided for @needMoreHelp.
  ///
  /// In en, this message translates to:
  /// **'Need more help?'**
  String get needMoreHelp;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot your password?'**
  String get forgotYourPassword;

  /// No description provided for @whichPatientIsThisQuotationFor.
  ///
  /// In en, this message translates to:
  /// **'Which patient is this quotation for?'**
  String get whichPatientIsThisQuotationFor;

  /// No description provided for @whatAreOptiflowPoints.
  ///
  /// In en, this message translates to:
  /// **'What are OptiFlow points?'**
  String get whatAreOptiflowPoints;

  /// No description provided for @alreadyKnowWhatYouLike.
  ///
  /// In en, this message translates to:
  /// **'ALREADY KNOW WHAT YOU LIKE?'**
  String get alreadyKnowWhatYouLike;

  /// No description provided for @opticalStore.
  ///
  /// In en, this message translates to:
  /// **'Optical store'**
  String get opticalStore;

  /// No description provided for @optiflowOpticalStore.
  ///
  /// In en, this message translates to:
  /// **'OptiFlow optical store'**
  String get optiflowOpticalStore;

  /// No description provided for @opticalStoreSavedToYourFavorites.
  ///
  /// In en, this message translates to:
  /// **'Optical store saved to your favorites.'**
  String get opticalStoreSavedToYourFavorites;

  /// No description provided for @workOrders.
  ///
  /// In en, this message translates to:
  /// **'Work orders'**
  String get workOrders;

  /// No description provided for @workOrders2.
  ///
  /// In en, this message translates to:
  /// **'Work orders'**
  String get workOrders2;

  /// No description provided for @ordersSynchronizedWithTheBackend.
  ///
  /// In en, this message translates to:
  /// **'Orders synchronized with the backend.'**
  String get ordersSynchronizedWithTheBackend;

  /// No description provided for @lastVisit.
  ///
  /// In en, this message translates to:
  /// **'LAST VISIT'**
  String get lastVisit;

  /// No description provided for @latestPrescription.
  ///
  /// In en, this message translates to:
  /// **'Latest Prescription'**
  String get latestPrescription;

  /// No description provided for @latestPrescription2.
  ///
  /// In en, this message translates to:
  /// **'Latest prescription'**
  String get latestPrescription2;

  /// No description provided for @lastCheckUp.
  ///
  /// In en, this message translates to:
  /// **'Last check-up'**
  String get lastCheckUp;

  /// No description provided for @last30Days.
  ///
  /// In en, this message translates to:
  /// **'last 30 days'**
  String get last30Days;

  /// No description provided for @englishUnitedStates.
  ///
  /// In en, this message translates to:
  /// **'English (United States)'**
  String get englishUnitedStates;

  /// No description provided for @spanishLatinAmerica.
  ///
  /// In en, this message translates to:
  /// **'Spanish (Latin America)'**
  String get spanishLatinAmerica;

  /// No description provided for @canceled2.
  ///
  /// In en, this message translates to:
  /// **'Canceled'**
  String get canceled2;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose language'**
  String get chooseLanguage;

  /// No description provided for @languageSaved.
  ///
  /// In en, this message translates to:
  /// **'Language saved'**
  String get languageSaved;

  /// No description provided for @workshopStatus.
  ///
  /// In en, this message translates to:
  /// **'In the workshop'**
  String get workshopStatus;

  /// No description provided for @qualityControlStatus.
  ///
  /// In en, this message translates to:
  /// **'Quality control'**
  String get qualityControlStatus;

  /// No description provided for @readyForDeliveryStatus.
  ///
  /// In en, this message translates to:
  /// **'Ready for delivery'**
  String get readyForDeliveryStatus;

  /// No description provided for @salesReportLabel.
  ///
  /// In en, this message translates to:
  /// **'Sales'**
  String get salesReportLabel;

  /// No description provided for @singleUnit.
  ///
  /// In en, this message translates to:
  /// **'unit'**
  String get singleUnit;

  /// No description provided for @orderPatientDue.
  ///
  /// In en, this message translates to:
  /// **'{value1} for {value2}: {value3}.'**
  String orderPatientDue(String value1, String value2, String value3);

  /// No description provided for @termsAcceptanceTitle.
  ///
  /// In en, this message translates to:
  /// **'1. Acceptance'**
  String get termsAcceptanceTitle;

  /// No description provided for @termsAcceptance1.
  ///
  /// In en, this message translates to:
  /// **'By creating your account you accept these Terms of Service and the OptiFlow Privacy Policy. If you do not agree, please do not use the app.'**
  String get termsAcceptance1;

  /// No description provided for @termsAcceptance2.
  ///
  /// In en, this message translates to:
  /// **'Last updated: November 2026.'**
  String get termsAcceptance2;

  /// No description provided for @termsServiceTitle.
  ///
  /// In en, this message translates to:
  /// **'2. The service'**
  String get termsServiceTitle;

  /// No description provided for @termsService1.
  ///
  /// In en, this message translates to:
  /// **'OptiFlow connects patients with optical stores to book eye examinations, check prescriptions, browse frames and follow their orders.'**
  String get termsService1;

  /// No description provided for @termsService2.
  ///
  /// In en, this message translates to:
  /// **'The app does not replace in-person care: the examination, the prescription and the lens fitting are the responsibility of the store\'s optometrist.'**
  String get termsService2;

  /// No description provided for @termsService3.
  ///
  /// In en, this message translates to:
  /// **'The virtual try-on is only a guide. Size and final fit are confirmed at the store.'**
  String get termsService3;

  /// No description provided for @termsAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'3. Your account'**
  String get termsAccountTitle;

  /// No description provided for @termsAccount1.
  ///
  /// In en, this message translates to:
  /// **'Register with real information: your name, email and phone number.'**
  String get termsAccount1;

  /// No description provided for @termsAccount2.
  ///
  /// In en, this message translates to:
  /// **'Keep your password private and sign out on shared devices.'**
  String get termsAccount2;

  /// No description provided for @termsAccount3.
  ///
  /// In en, this message translates to:
  /// **'Accounts used to impersonate someone else or to book fake appointments may be suspended.'**
  String get termsAccount3;

  /// No description provided for @termsOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'4. Appointments, orders and payments'**
  String get termsOrdersTitle;

  /// No description provided for @termsOrders1.
  ///
  /// In en, this message translates to:
  /// **'Appointments depend on the time slots each store publishes. If you cannot attend, cancel from My appointments to free the slot.'**
  String get termsOrders1;

  /// No description provided for @termsOrders2.
  ///
  /// In en, this message translates to:
  /// **'Prices are shown in soles (S/) as stated in your quotation, and payment is made at the store.'**
  String get termsOrders2;

  /// No description provided for @termsOrders3.
  ///
  /// In en, this message translates to:
  /// **'Delivery dates are estimates and may change if the workshop needs more time.'**
  String get termsOrders3;

  /// No description provided for @termsOrders4.
  ///
  /// In en, this message translates to:
  /// **'OptiFlow points have no cash value and can only be used as a benefit at the store.'**
  String get termsOrders4;

  /// No description provided for @privacyDataTitle.
  ///
  /// In en, this message translates to:
  /// **'5. Data we collect'**
  String get privacyDataTitle;

  /// No description provided for @privacyData1.
  ///
  /// In en, this message translates to:
  /// **'Your name, email, phone number and date of birth.'**
  String get privacyData1;

  /// No description provided for @privacyData2.
  ///
  /// In en, this message translates to:
  /// **'The appointments, clinical records, prescriptions, quotations and orders that the store registers for you.'**
  String get privacyData2;

  /// No description provided for @privacyData3.
  ///
  /// In en, this message translates to:
  /// **'The camera is only used for the virtual try-on and is processed on your phone; the images are not stored.'**
  String get privacyData3;

  /// No description provided for @privacyUseTitle.
  ///
  /// In en, this message translates to:
  /// **'6. How we use your data'**
  String get privacyUseTitle;

  /// No description provided for @privacyUse1.
  ///
  /// In en, this message translates to:
  /// **'To manage your appointments, prescriptions and orders and to send you reminders about them.'**
  String get privacyUse1;

  /// No description provided for @privacyUse2.
  ///
  /// In en, this message translates to:
  /// **'Only authorized store staff can see your clinical record, according to their role.'**
  String get privacyUse2;

  /// No description provided for @privacyUse3.
  ///
  /// In en, this message translates to:
  /// **'We do not sell or share your data with third parties for commercial purposes.'**
  String get privacyUse3;

  /// No description provided for @privacyUse4.
  ///
  /// In en, this message translates to:
  /// **'Your password is stored encrypted and the connection to the server uses HTTPS.'**
  String get privacyUse4;

  /// No description provided for @privacyRightsTitle.
  ///
  /// In en, this message translates to:
  /// **'7. Your rights'**
  String get privacyRightsTitle;

  /// No description provided for @privacyRights1.
  ///
  /// In en, this message translates to:
  /// **'You can update your name and phone number from My profile.'**
  String get privacyRights1;

  /// No description provided for @privacyRights2.
  ///
  /// In en, this message translates to:
  /// **'You can ask the store for a copy or the deletion of your data, under Peru\'s Personal Data Protection Law (Law No. 29733).'**
  String get privacyRights2;

  /// No description provided for @privacyRights3.
  ///
  /// In en, this message translates to:
  /// **'Clinical records are kept for the time required by health regulations.'**
  String get privacyRights3;

  /// No description provided for @termsChangesTitle.
  ///
  /// In en, this message translates to:
  /// **'8. Changes'**
  String get termsChangesTitle;

  /// No description provided for @termsChanges1.
  ///
  /// In en, this message translates to:
  /// **'If we change these terms we will let you know in the app. Continuing to use it means you accept the new version.'**
  String get termsChanges1;

  /// No description provided for @stageNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get stageNotStarted;

  /// No description provided for @stageQualityControl.
  ///
  /// In en, this message translates to:
  /// **'Quality control'**
  String get stageQualityControl;

  /// No description provided for @stageReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get stageReady;

  /// No description provided for @nearMe.
  ///
  /// In en, this message translates to:
  /// **'Near me'**
  String get nearMe;

  /// No description provided for @firstAvailable.
  ///
  /// In en, this message translates to:
  /// **'First available'**
  String get firstAvailable;

  /// No description provided for @saleClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get saleClosed;

  /// No description provided for @noServerConnection.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the server. Please try again in a moment.'**
  String get noServerConnection;

  /// No description provided for @sessionExpiredSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get sessionExpiredSignInAgain;

  /// No description provided for @invalidAuthResponseFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid authentication response.'**
  String get invalidAuthResponseFromServer;

  /// No description provided for @invalidAuthResponse.
  ///
  /// In en, this message translates to:
  /// **'Invalid authentication response.'**
  String get invalidAuthResponse;

  /// No description provided for @prescriptionDoesNotMatchRecord.
  ///
  /// In en, this message translates to:
  /// **'The prescription received does not belong to this record.'**
  String get prescriptionDoesNotMatchRecord;

  /// No description provided for @incompletePrescriptionFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an incomplete prescription.'**
  String get incompletePrescriptionFromServer;

  /// No description provided for @paymentLinkFailed.
  ///
  /// In en, this message translates to:
  /// **'The payment link could not be generated.'**
  String get paymentLinkFailed;

  /// No description provided for @invalidStaffListFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid staff list.'**
  String get invalidStaffListFromServer;

  /// No description provided for @invalidCommercialIdFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid commercial identifier.'**
  String get invalidCommercialIdFromServer;

  /// No description provided for @invalidAmountFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid amount.'**
  String get invalidAmountFromServer;

  /// No description provided for @unknownQuotationStatusFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an unknown quotation status.'**
  String get unknownQuotationStatusFromServer;

  /// No description provided for @quotationWithoutProducts.
  ///
  /// In en, this message translates to:
  /// **'The quotation received has no products.'**
  String get quotationWithoutProducts;

  /// No description provided for @invalidQuantityReceived.
  ///
  /// In en, this message translates to:
  /// **'The quantity received is not valid.'**
  String get invalidQuantityReceived;

  /// No description provided for @unknownSaleStatusFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an unknown sale status.'**
  String get unknownSaleStatusFromServer;

  /// No description provided for @invalidInventoryListFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid inventory list.'**
  String get invalidInventoryListFromServer;

  /// No description provided for @invalidNotificationsFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned invalid notifications.'**
  String get invalidNotificationsFromServer;

  /// No description provided for @invalidPointsBalanceFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid points balance.'**
  String get invalidPointsBalanceFromServer;

  /// No description provided for @invalidWorkOrderFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid work order.'**
  String get invalidWorkOrderFromServer;

  /// No description provided for @invalidReportFromServer.
  ///
  /// In en, this message translates to:
  /// **'The server returned an invalid report.'**
  String get invalidReportFromServer;

  /// No description provided for @rangeTooShortForSlot.
  ///
  /// In en, this message translates to:
  /// **'The range is too short for a time slot.'**
  String get rangeTooShortForSlot;

  /// No description provided for @patientDoesNotMatchRecord.
  ///
  /// In en, this message translates to:
  /// **'The patient received does not match the requested record.'**
  String get patientDoesNotMatchRecord;

  /// No description provided for @enterValue.
  ///
  /// In en, this message translates to:
  /// **'Enter {value1}.'**
  String enterValue(String value1);

  /// No description provided for @valueMustBeBetween.
  ///
  /// In en, this message translates to:
  /// **'{value1} must be between -{value2} and {value2}.'**
  String valueMustBeBetween(String value1, String value2);

  /// No description provided for @axisMustBeBetween.
  ///
  /// In en, this message translates to:
  /// **'{value1} must be between 0 and 180 degrees.'**
  String axisMustBeBetween(String value1);

  /// No description provided for @additionMustBeBetween.
  ///
  /// In en, this message translates to:
  /// **'The addition must be between 0 and 4.'**
  String get additionMustBeBetween;

  /// No description provided for @treatmentFrameMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Treatment and frame can have up to 255 characters.'**
  String get treatmentFrameMaxLength;

  /// No description provided for @maxItemsPerField.
  ///
  /// In en, this message translates to:
  /// **'Enter at most 20 items per field.'**
  String get maxItemsPerField;

  /// No description provided for @maxCharsPerItem.
  ///
  /// In en, this message translates to:
  /// **'Each item can have up to 100 characters.'**
  String get maxCharsPerItem;

  /// No description provided for @familyHistoryMaxLength.
  ///
  /// In en, this message translates to:
  /// **'Family history can have up to 1000 characters.'**
  String get familyHistoryMaxLength;

  /// No description provided for @sphereOd.
  ///
  /// In en, this message translates to:
  /// **'The OD sphere'**
  String get sphereOd;

  /// No description provided for @cylinderOd.
  ///
  /// In en, this message translates to:
  /// **'The OD cylinder'**
  String get cylinderOd;

  /// No description provided for @axisOd.
  ///
  /// In en, this message translates to:
  /// **'The OD axis'**
  String get axisOd;

  /// No description provided for @sphereOs.
  ///
  /// In en, this message translates to:
  /// **'The OS sphere'**
  String get sphereOs;

  /// No description provided for @cylinderOs.
  ///
  /// In en, this message translates to:
  /// **'The OS cylinder'**
  String get cylinderOs;

  /// No description provided for @axisOs.
  ///
  /// In en, this message translates to:
  /// **'The OS axis'**
  String get axisOs;

  /// No description provided for @registeredOnDate.
  ///
  /// In en, this message translates to:
  /// **'Registered on {value1}'**
  String registeredOnDate(String value1);

  /// No description provided for @lensesCountDetail.
  ///
  /// In en, this message translates to:
  /// **'{value1} lenses · {value2}'**
  String lensesCountDetail(String value1, String value2);

  /// No description provided for @emailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'email@gmail.com'**
  String get emailPlaceholder;

  /// No description provided for @staffEmailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'camila@email.com'**
  String get staffEmailPlaceholder;

  /// No description provided for @onePrescription.
  ///
  /// In en, this message translates to:
  /// **'1 prescription'**
  String get onePrescription;

  /// No description provided for @prescriptionsCount.
  ///
  /// In en, this message translates to:
  /// **'{value1} prescriptions'**
  String prescriptionsCount(String value1);

  /// No description provided for @pendingCount.
  ///
  /// In en, this message translates to:
  /// **'{value1} pending'**
  String pendingCount(String value1);

  /// No description provided for @onePatientCount.
  ///
  /// In en, this message translates to:
  /// **'{value1} patient'**
  String onePatientCount(String value1);

  /// No description provided for @patientsCount.
  ///
  /// In en, this message translates to:
  /// **'{value1} patients'**
  String patientsCount(String value1);

  /// No description provided for @todayLower.
  ///
  /// In en, this message translates to:
  /// **'today'**
  String get todayLower;

  /// No description provided for @timeRange.
  ///
  /// In en, this message translates to:
  /// **'{value1} to {value2}'**
  String timeRange(String value1, String value2);

  /// No description provided for @lensSingleVision156.
  ///
  /// In en, this message translates to:
  /// **'Single vision 1.56'**
  String get lensSingleVision156;

  /// No description provided for @lensSingleVision160Thin.
  ///
  /// In en, this message translates to:
  /// **'Single vision 1.60 thin'**
  String get lensSingleVision160Thin;

  /// No description provided for @lensBifocal.
  ///
  /// In en, this message translates to:
  /// **'Bifocal'**
  String get lensBifocal;

  /// No description provided for @lensProgressive.
  ///
  /// In en, this message translates to:
  /// **'Progressive'**
  String get lensProgressive;

  /// No description provided for @treatmentAntiReflective.
  ///
  /// In en, this message translates to:
  /// **'Anti-reflective'**
  String get treatmentAntiReflective;

  /// No description provided for @treatmentBlueLightFilter.
  ///
  /// In en, this message translates to:
  /// **'Blue light filter'**
  String get treatmentBlueLightFilter;

  /// No description provided for @treatmentPhotochromic.
  ///
  /// In en, this message translates to:
  /// **'Photochromic'**
  String get treatmentPhotochromic;

  /// No description provided for @appointmentsTab.
  ///
  /// In en, this message translates to:
  /// **'Visits'**
  String get appointmentsTab;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
