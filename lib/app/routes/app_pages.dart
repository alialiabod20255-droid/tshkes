import 'package:get/get.dart';

import '../modules/splash/splash_binding.dart';
import '../modules/splash/splash_view.dart';
import '../modules/onboarding/onboarding_binding.dart';
import '../modules/onboarding/onboarding_view.dart';
import '../modules/auth/login/login_binding.dart';
import '../modules/auth/login/login_view.dart';
import '../modules/auth/register/register_binding.dart';
import '../modules/auth/register/register_view.dart';
import '../modules/home/home_binding.dart';
import '../modules/home/home_view.dart';
import '../modules/dashboard/dashboard_binding.dart';
import '../modules/dashboard/dashboard_view.dart';

// Patient Management
import '../modules/patients/patients_list/patients_list_binding.dart';
import '../modules/patients/patients_list/patients_list_view.dart';
import '../modules/patients/patient_details/patient_details_binding.dart';
import '../modules/patients/patient_details/patient_details_view.dart';
import '../modules/patients/add_patient/add_patient_binding.dart';
import '../modules/patients/add_patient/add_patient_view.dart';
import '../modules/patients/edit_patient/edit_patient_binding.dart';
import '../modules/patients/edit_patient/edit_patient_view.dart';
import '../modules/patients/patient_history/patient_history_binding.dart';
import '../modules/patients/patient_history/patient_history_view.dart';

// Image Analysis
import '../modules/analysis/camera_capture/camera_capture_binding.dart';
import '../modules/analysis/camera_capture/camera_capture_view.dart';
import '../modules/analysis/image_preview/image_preview_binding.dart';
import '../modules/analysis/image_preview/image_preview_view.dart';
import '../modules/analysis/image_analysis/image_analysis_binding.dart';
import '../modules/analysis/image_analysis/image_analysis_view.dart';
import '../modules/analysis/analysis_results/analysis_results_binding.dart';
import '../modules/analysis/analysis_results/analysis_results_view.dart';
import '../modules/analysis/results_history/results_history_binding.dart';
import '../modules/analysis/results_history/results_history_view.dart';

// Doctor Dashboard
import '../modules/doctor/doctor_dashboard/doctor_dashboard_binding.dart';
import '../modules/doctor/doctor_dashboard/doctor_dashboard_view.dart';
import '../modules/doctor/doctor_profile/doctor_profile_binding.dart';
import '../modules/doctor/doctor_profile/doctor_profile_view.dart';
import '../modules/doctor/doctor_patients/doctor_patients_binding.dart';
import '../modules/doctor/doctor_patients/doctor_patients_view.dart';
import '../modules/doctor/doctor_statistics/doctor_statistics_binding.dart';
import '../modules/doctor/doctor_statistics/doctor_statistics_view.dart';
import '../modules/doctor/doctor_reports/doctor_reports_binding.dart';
import '../modules/doctor/doctor_reports/doctor_reports_view.dart';

// Settings & Profile
import '../modules/settings/settings_binding.dart';
import '../modules/settings/settings_view.dart';
import '../modules/profile/profile_binding.dart';
import '../modules/profile/profile_view.dart';
import '../modules/profile/edit_profile/edit_profile_binding.dart';
import '../modules/profile/edit_profile/edit_profile_view.dart';
import '../modules/settings/change_password/change_password_binding.dart';
import '../modules/settings/change_password/change_password_view.dart';
import '../modules/settings/notifications/notifications_binding.dart';
import '../modules/settings/notifications/notifications_view.dart';
import '../modules/settings/language/language_binding.dart';
import '../modules/settings/language/language_view.dart';
import '../modules/settings/theme/theme_binding.dart';
import '../modules/settings/theme/theme_view.dart';

// Help & Support
import '../modules/help/help_binding.dart';
import '../modules/help/help_view.dart';
import '../modules/support/support_binding.dart';
import '../modules/support/support_view.dart';
import '../modules/help/faq/faq_binding.dart';
import '../modules/help/faq/faq_view.dart';
import '../modules/support/contact/contact_binding.dart';
import '../modules/support/contact/contact_view.dart';
import '../modules/about/about_binding.dart';
import '../modules/about/about_view.dart';
import '../modules/legal/privacy_policy/privacy_policy_binding.dart';
import '../modules/legal/privacy_policy/privacy_policy_view.dart';
import '../modules/legal/terms_conditions/terms_conditions_binding.dart';
import '../modules/legal/terms_conditions/terms_conditions_view.dart';

// Medical Information
import '../modules/medical_info/skin_diseases_info/skin_diseases_info_binding.dart';
import '../modules/medical_info/skin_diseases_info/skin_diseases_info_view.dart';
import '../modules/medical_info/disease_details/disease_details_binding.dart';
import '../modules/medical_info/disease_details/disease_details_view.dart';
import '../modules/medical_info/prevention_tips/prevention_tips_binding.dart';
import '../modules/medical_info/prevention_tips/prevention_tips_view.dart';
import '../modules/medical_info/treatment_guide/treatment_guide_binding.dart';
import '../modules/medical_info/treatment_guide/treatment_guide_view.dart';

// Reports & Analytics
import '../modules/reports/reports_binding.dart';
import '../modules/reports/reports_view.dart';
import '../modules/analytics/analytics_binding.dart';
import '../modules/analytics/analytics_view.dart';
import '../modules/data/export_data/export_data_binding.dart';
import '../modules/data/export_data/export_data_view.dart';
import '../modules/data/backup_restore/backup_restore_binding.dart';
import '../modules/data/backup_restore/backup_restore_view.dart';

// Additional Features
import '../modules/features/appointment_booking/appointment_booking_binding.dart';
import '../modules/features/appointment_booking/appointment_booking_view.dart';
import '../modules/features/telemedicine/telemedicine_binding.dart';
import '../modules/features/telemedicine/telemedicine_view.dart';
import '../modules/features/medication_reminder/medication_reminder_binding.dart';
import '../modules/features/medication_reminder/medication_reminder_view.dart';
import '../modules/features/symptom_checker/symptom_checker_binding.dart';
import '../modules/features/symptom_checker/symptom_checker_view.dart';
import '../modules/features/health_tips/health_tips_binding.dart';
import '../modules/features/health_tips/health_tips_view.dart';
import '../modules/features/emergency_contacts/emergency_contacts_binding.dart';
import '../modules/features/emergency_contacts/emergency_contacts_view.dart';

import 'app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.ONBOARDING,
      page: () => OnboardingView(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.REGISTER,
      page: () => RegisterView(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => DashboardView(),
      binding: DashboardBinding(),
    ),
    
    // Patient Management
    GetPage(
      name: AppRoutes.PATIENTS_LIST,
      page: () => PatientsListView(),
      binding: PatientsListBinding(),
    ),
    GetPage(
      name: AppRoutes.PATIENT_DETAILS,
      page: () => PatientDetailsView(),
      binding: PatientDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.ADD_PATIENT,
      page: () => AddPatientView(),
      binding: AddPatientBinding(),
    ),
    GetPage(
      name: AppRoutes.EDIT_PATIENT,
      page: () => EditPatientView(),
      binding: EditPatientBinding(),
    ),
    GetPage(
      name: AppRoutes.PATIENT_HISTORY,
      page: () => PatientHistoryView(),
      binding: PatientHistoryBinding(),
    ),
    
    // Image Analysis
    GetPage(
      name: AppRoutes.CAMERA_CAPTURE,
      page: () => CameraCaptureView(),
      binding: CameraCaptureBinding(),
    ),
    GetPage(
      name: AppRoutes.IMAGE_PREVIEW,
      page: () => ImagePreviewView(),
      binding: ImagePreviewBinding(),
    ),
    GetPage(
      name: AppRoutes.IMAGE_ANALYSIS,
      page: () => ImageAnalysisView(),
      binding: ImageAnalysisBinding(),
    ),
    GetPage(
      name: AppRoutes.ANALYSIS_RESULTS,
      page: () => AnalysisResultsView(),
      binding: AnalysisResultsBinding(),
    ),
    GetPage(
      name: AppRoutes.RESULTS_HISTORY,
      page: () => ResultsHistoryView(),
      binding: ResultsHistoryBinding(),
    ),
    
    // Doctor Dashboard
    GetPage(
      name: AppRoutes.DOCTOR_DASHBOARD,
      page: () => DoctorDashboardView(),
      binding: DoctorDashboardBinding(),
    ),
    GetPage(
      name: AppRoutes.DOCTOR_PROFILE,
      page: () => DoctorProfileView(),
      binding: DoctorProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.DOCTOR_PATIENTS,
      page: () => DoctorPatientsView(),
      binding: DoctorPatientsBinding(),
    ),
    GetPage(
      name: AppRoutes.DOCTOR_STATISTICS,
      page: () => DoctorStatisticsView(),
      binding: DoctorStatisticsBinding(),
    ),
    GetPage(
      name: AppRoutes.DOCTOR_REPORTS,
      page: () => DoctorReportsView(),
      binding: DoctorReportsBinding(),
    ),
    
    // Settings & Profile
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => SettingsView(),
      binding: SettingsBinding(),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.EDIT_PROFILE,
      page: () => EditProfileView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.CHANGE_PASSWORD,
      page: () => ChangePasswordView(),
      binding: ChangePasswordBinding(),
    ),
    GetPage(
      name: AppRoutes.NOTIFICATIONS,
      page: () => NotificationsView(),
      binding: NotificationsBinding(),
    ),
    GetPage(
      name: AppRoutes.LANGUAGE,
      page: () => LanguageView(),
      binding: LanguageBinding(),
    ),
    GetPage(
      name: AppRoutes.THEME,
      page: () => ThemeView(),
      binding: ThemeBinding(),
    ),
    
    // Help & Support
    GetPage(
      name: AppRoutes.HELP,
      page: () => HelpView(),
      binding: HelpBinding(),
    ),
    GetPage(
      name: AppRoutes.SUPPORT,
      page: () => SupportView(),
      binding: SupportBinding(),
    ),
    GetPage(
      name: AppRoutes.FAQ,
      page: () => FaqView(),
      binding: FaqBinding(),
    ),
    GetPage(
      name: AppRoutes.CONTACT,
      page: () => ContactView(),
      binding: ContactBinding(),
    ),
    GetPage(
      name: AppRoutes.ABOUT,
      page: () => AboutView(),
      binding: AboutBinding(),
    ),
    GetPage(
      name: AppRoutes.PRIVACY_POLICY,
      page: () => PrivacyPolicyView(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: AppRoutes.TERMS_CONDITIONS,
      page: () => TermsConditionsView(),
      binding: TermsConditionsBinding(),
    ),
    
    // Medical Information
    GetPage(
      name: AppRoutes.SKIN_DISEASES_INFO,
      page: () => SkinDiseasesInfoView(),
      binding: SkinDiseasesInfoBinding(),
    ),
    GetPage(
      name: AppRoutes.DISEASE_DETAILS,
      page: () => DiseaseDetailsView(),
      binding: DiseaseDetailsBinding(),
    ),
    GetPage(
      name: AppRoutes.PREVENTION_TIPS,
      page: () => PreventionTipsView(),
      binding: PreventionTipsBinding(),
    ),
    GetPage(
      name: AppRoutes.TREATMENT_GUIDE,
      page: () => TreatmentGuideView(),
      binding: TreatmentGuideBinding(),
    ),
    
    // Reports & Analytics
    GetPage(
      name: AppRoutes.REPORTS,
      page: () => ReportsView(),
      binding: ReportsBinding(),
    ),
    GetPage(
      name: AppRoutes.ANALYTICS,
      page: () => AnalyticsView(),
      binding: AnalyticsBinding(),
    ),
    GetPage(
      name: AppRoutes.EXPORT_DATA,
      page: () => ExportDataView(),
      binding: ExportDataBinding(),
    ),
    GetPage(
      name: AppRoutes.BACKUP_RESTORE,
      page: () => BackupRestoreView(),
      binding: BackupRestoreBinding(),
    ),
    
    // Additional Features
    GetPage(
      name: AppRoutes.APPOINTMENT_BOOKING,
      page: () => AppointmentBookingView(),
      binding: AppointmentBookingBinding(),
    ),
    GetPage(
      name: AppRoutes.TELEMEDICINE,
      page: () => TelemedicineView(),
      binding: TelemedicineBinding(),
    ),
    GetPage(
      name: AppRoutes.MEDICATION_REMINDER,
      page: () => MedicationReminderView(),
      binding: MedicationReminderBinding(),
    ),
    GetPage(
      name: AppRoutes.SYMPTOM_CHECKER,
      page: () => SymptomCheckerView(),
      binding: SymptomCheckerBinding(),
    ),
    GetPage(
      name: AppRoutes.HEALTH_TIPS,
      page: () => HealthTipsView(),
      binding: HealthTipsBinding(),
    ),
    GetPage(
      name: AppRoutes.EMERGENCY_CONTACTS,
      page: () => EmergencyContactsView(),
      binding: EmergencyContactsBinding(),
    ),
  ];
}