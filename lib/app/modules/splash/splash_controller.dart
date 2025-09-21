import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import '../../core/services/database_service.dart';
import '../../core/services/ml_service.dart';

class SplashController extends GetxController {
  final RxBool isLoading = true.obs;
  final RxString loadingText = 'جاري التحميل...'.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    try {
      // Initialize services step by step
      await _updateLoadingText('تهيئة قاعدة البيانات...');
      await Future.delayed(Duration(milliseconds: 500));
      
      await _updateLoadingText('تحميل نموذج الذكاء الاصطناعي...');
      await Future.delayed(Duration(milliseconds: 1000));
      
      await _updateLoadingText('إعداد الواجهات...');
      await Future.delayed(Duration(milliseconds: 500));
      
      await _updateLoadingText('اكتمل التحميل...');
      await Future.delayed(Duration(milliseconds: 500));
      
      // Check if user is first time
      final databaseService = Get.find<DatabaseService>();
      final isFirstTime = databaseService.getSetting<bool>('isFirstTime', defaultValue: true);
      
      if (isFirstTime == true) {
        // First time user - go to onboarding
        Get.offAllNamed(AppRoutes.ONBOARDING);
      } else {
        // Returning user - go to home
        Get.offAllNamed(AppRoutes.HOME);
      }
      
    } catch (e) {
      print('Error initializing app: $e');
      // Even if there's an error, navigate to onboarding
      Get.offAllNamed(AppRoutes.ONBOARDING);
    }
  }

  Future<void> _updateLoadingText(String text) async {
    loadingText.value = text;
    await Future.delayed(Duration(milliseconds: 100));
  }
}