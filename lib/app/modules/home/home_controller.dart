import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/services/database_service.dart';
import '../../routes/app_routes.dart';

class HomeController extends GetxController {
  final DatabaseService _databaseService = Get.find<DatabaseService>();
  final ImagePicker _imagePicker = ImagePicker();

  final RxInt currentIndex = 0.obs;
  final RxList<Map<String, dynamic>> recentAnalyses = <Map<String, dynamic>>[].obs;

  // Stats
  int get totalPatients => _databaseService.getAllPatients().length;
  int get totalAnalyses => _databaseService.getAllDiagnoses().length;
  int get todayAnalyses {
    final today = DateTime.now();
    final todayStart = DateTime(today.year, today.month, today.day);
    final todayEnd = todayStart.add(Duration(days: 1));
    return _databaseService.getDiagnosesByDateRange(todayStart, todayEnd).length;
  }
  int get averageAccuracy {
    final diagnoses = _databaseService.getAllDiagnoses();
    if (diagnoses.isEmpty) return 0;
    
    final totalConfidence = diagnoses.fold<double>(
      0.0, 
      (sum, diagnosis) => sum + diagnosis.confidence,
    );
    
    return (totalConfidence / diagnoses.length * 100).round();
  }

  @override
  void onInit() {
    super.onInit();
    _loadRecentAnalyses();
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }

  void _loadRecentAnalyses() {
    final diagnoses = _databaseService.getRecentDiagnoses(limit: 5);
    
    recentAnalyses.value = diagnoses.map((diagnosis) {
      final patient = _databaseService.getPatient(diagnosis.patientId);
      return {
        'id': diagnosis.id,
        'patientName': patient?.name ?? 'مريض غير محدد',
        'diagnosis': diagnosis.diseaseName,
        'confidence': (diagnosis.confidence * 100).round(),
        'date': _formatDate(diagnosis.createdAt),
        'severity': diagnosis.severity,
      };
    }).toList();
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);
    
    if (difference.inDays == 0) {
      if (difference.inHours == 0) {
        return 'منذ ${difference.inMinutes} دقيقة';
      }
      return 'منذ ${difference.inHours} ساعة';
    } else if (difference.inDays == 1) {
      return 'أمس';
    } else if (difference.inDays < 7) {
      return 'منذ ${difference.inDays} أيام';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  Future<void> pickImageFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
      );
      
      if (image != null) {
        Get.toNamed(
          AppRoutes.IMAGE_PREVIEW,
          arguments: {'imagePath': image.path},
        );
      }
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل في اختيار الصورة: $e',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  void refreshData() {
    _loadRecentAnalyses();
    update();
  }
}