import 'dart:io';
import 'dart:typed_data';
import 'package:get/get.dart';
import 'package:image/image.dart' as img;
import 'package:pytorch_lite/pytorch_lite.dart';

class MLService extends GetxService {
  ModelObjectDetection? _model;
  bool _isModelLoaded = false;

  // Disease classes - should match your Python training classes
  final List<String> _diseaseClasses = [
    'طبيعي',
    'سرطان الجلد',
    'الصدفية',
    'الأكزيما',
    'التهاب الجلد التماسي',
    'الوردية',
    'حب الشباب',
    'الثآليل',
    'الفطريات الجلدية',
    'البهاق',
  ];

  // Disease information
  final Map<String, Map<String, dynamic>> _diseaseInfo = {
    'طبيعي': {
      'description': 'الجلد يبدو طبيعياً وصحياً',
      'severity': 'normal',
      'symptoms': ['لا توجد أعراض واضحة'],
      'recommendations': [
        'الحفاظ على نظافة الجلد',
        'استخدام مرطب مناسب',
        'تجنب التعرض المفرط للشمس',
      ],
      'treatmentPlan': ['المتابعة الدورية للجلد'],
      'requiresUrgentCare': false,
    },
    'سرطان الجلد': {
      'description': 'نمو غير طبيعي في خلايا الجلد قد يكون خبيثاً',
      'severity': 'severe',
      'symptoms': [
        'تغير في شكل أو لون الشامة',
        'نزيف من الشامة',
        'حكة أو ألم',
        'تقرحات لا تشفى',
      ],
      'recommendations': [
        'مراجعة طبيب الأمراض الجلدية فوراً',
        'إجراء خزعة للتأكد من التشخيص',
        'تجنب التعرض للشمس',
        'استخدام واقي الشمس',
      ],
      'treatmentPlan': [
        'استشارة طبيب مختص',
        'إجراء فحوصات إضافية',
        'العلاج حسب نوع ومرحلة السرطان',
      ],
      'requiresUrgentCare': true,
    },
    'الصدفية': {
      'description': 'مرض جلدي مزمن يسبب تراكم خلايا الجلد',
      'severity': 'moderate',
      'symptoms': [
        'بقع حمراء مغطاة بقشور فضية',
        'جفاف وتشقق الجلد',
        'حكة وحرقة',
        'تورم المفاصل أحياناً',
      ],
      'recommendations': [
        'استخدام مرطبات قوية',
        'تجنب المحفزات',
        'العلاج بالضوء تحت إشراف طبي',
        'إدارة التوتر',
      ],
      'treatmentPlan': [
        'كريمات الكورتيزون الموضعية',
        'مرطبات طبية',
        'أدوية مثبطة للمناعة عند الحاجة',
      ],
      'requiresUrgentCare': false,
    },
    'الأكزيما': {
      'description': 'التهاب جلدي مزمن يسبب حكة واحمرار',
      'severity': 'mild',
      'symptoms': [
        'حكة شديدة',
        'احمرار والتهاب',
        'جفاف وتقشر',
        'تكون قشور أو فقاعات',
      ],
      'recommendations': [
        'استخدام مرطبات خالية من العطور',
        'تجنب المواد المهيجة',
        'الاستحمام بماء فاتر',
        'ارتداء ملابس قطنية ناعمة',
      ],
      'treatmentPlan': [
        'مرطبات طبية',
        'كريمات مضادة للالتهاب',
        'مضادات الهيستامين عند الحاجة',
      ],
      'requiresUrgentCare': false,
    },
    'التهاب الجلد التماسي': {
      'description': 'التهاب ناتج عن ملامسة مادة مهيجة أو مسببة للحساسية',
      'severity': 'mild',
      'symptoms': [
        'احمرار وتورم',
        'حكة أو حرقة',
        'ظهور فقاعات',
        'تقشر الجلد',
      ],
      'recommendations': [
        'تجنب المادة المسببة',
        'غسل المنطقة بالماء البارد',
        'استخدام كمادات باردة',
        'تجنب الحك',
      ],
      'treatmentPlan': [
        'كريمات الكورتيزون',
        'مضادات الهيستامين',
        'مرطبات مهدئة',
      ],
      'requiresUrgentCare': false,
    },
    'الوردية': {
      'description': 'مرض جلدي مزمن يؤثر على الوجه',
      'severity': 'mild',
      'symptoms': [
        'احمرار مستمر في الوجه',
        'ظهور أوعية دموية صغيرة',
        'نتوءات حمراء',
        'حرقة أو لسعة',
      ],
      'recommendations': [
        'تجنب المحفزات (الشمس، الطعام الحار)',
        'استخدام واقي الشمس',
        'منتجات لطيفة على البشرة',
        'تجنب فرك الوجه',
      ],
      'treatmentPlan': [
        'كريمات مضادة للالتهاب',
        'مضادات حيوية موضعية',
        'واقي الشمس يومياً',
      ],
      'requiresUrgentCare': false,
    },
    'حب الشباب': {
      'description': 'التهاب في الغدد الدهنية وبصيلات الشعر',
      'severity': 'mild',
      'symptoms': [
        'ظهور بثور وحبوب',
        'رؤوس سوداء وبيضاء',
        'التهاب واحمرار',
        'ندبات أحياناً',
      ],
      'recommendations': [
        'تنظيف الوجه بلطف',
        'تجنب عصر الحبوب',
        'استخدام منتجات خالية من الزيوت',
        'تجنب لمس الوجه',
      ],
      'treatmentPlan': [
        'غسول طبي للوجه',
        'كريمات تحتوي على البنزويل بيروكسايد',
        'مضادات حيوية عند الحاجة',
      ],
      'requiresUrgentCare': false,
    },
    'الثآليل': {
      'description': 'نمو جلدي حميد ناتج عن فيروس',
      'severity': 'mild',
      'symptoms': [
        'نتوءات صغيرة خشنة',
        'لون مشابه للجلد أو أغمق',
        'قد تكون مؤلمة',
        'انتشار في مناطق أخرى',
      ],
      'recommendations': [
        'تجنب لمس الثآليل',
        'عدم مشاركة الأدوات الشخصية',
        'الحفاظ على جفاف المنطقة',
        'تقوية المناعة',
      ],
      'treatmentPlan': [
        'علاجات موضعية',
        'العلاج بالتبريد',
        'إزالة جراحية عند الحاجة',
      ],
      'requiresUrgentCare': false,
    },
    'الفطريات الجلدية': {
      'description': 'عدوى فطرية تصيب الجلد والأظافر والشعر',
      'severity': 'mild',
      'symptoms': [
        'بقع دائرية متقشرة',
        'حكة شديدة',
        'احمرار والتهاب',
        'تساقط الشعر في المنطقة المصابة',
      ],
      'recommendations': [
        'الحفاظ على جفاف المنطقة',
        'تجنب مشاركة الأدوات الشخصية',
        'ارتداء ملابس قطنية',
        'تغيير الجوارب يومياً',
      ],
      'treatmentPlan': [
        'كريمات مضادة للفطريات',
        'أدوية فموية عند الحاجة',
        'مضادات الهيستامين للحكة',
      ],
      'requiresUrgentCare': false,
    },
    'البهاق': {
      'description': 'فقدان الصبغة في مناطق من الجلد',
      'severity': 'mild',
      'symptoms': [
        'بقع بيضاء على الجلد',
        'فقدان لون الشعر',
        'تغير لون داخل الفم',
        'انتشار تدريجي',
      ],
      'recommendations': [
        'استخدام واقي الشمس قوي',
        'تجنب التعرض المفرط للشمس',
        'إدارة التوتر',
        'الدعم النفسي',
      ],
      'treatmentPlan': [
        'كريمات الكورتيزون',
        'العلاج بالضوء',
        'مثبطات المناعة الموضعية',
      ],
      'requiresUrgentCare': false,
    },
  };

  Future<MLService> init() async {
    try {
      await _loadModel();
      return this;
    } catch (e) {
      print('Error initializing ML Service: $e');
      return this;
    }
  }

  Future<void> _loadModel() async {
    try {
      // Load the PyTorch model
      _model = await ModelObjectDetection.loadModel(
        'assets/models/skin_disease_model.pt',
      );
      _isModelLoaded = true;
      print('Model loaded successfully');
    } catch (e) {
      print('Error loading model: $e');
      _isModelLoaded = false;
    }
  }

  bool get isModelLoaded => _isModelLoaded;

  Future<Map<String, dynamic>> analyzeImage(String imagePath) async {
    if (!_isModelLoaded) {
      throw Exception('Model not loaded');
    }

    try {
      // Preprocess image
      final processedImage = await _preprocessImage(imagePath);
      
      // Run inference
      final predictions = await _runInference(processedImage);
      
      // Get top prediction
      final topPrediction = _getTopPrediction(predictions);
      
      // Get disease information
      final diseaseInfo = _getDiseaseInfo(topPrediction['className']);
      
      return {
        'diseaseName': topPrediction['className'],
        'confidence': topPrediction['confidence'],
        'allPredictions': predictions,
        'severity': diseaseInfo['severity'],
        'description': diseaseInfo['description'],
        'symptoms': diseaseInfo['symptoms'],
        'recommendations': diseaseInfo['recommendations'],
        'treatmentPlan': diseaseInfo['treatmentPlan'],
        'requiresUrgentCare': diseaseInfo['requiresUrgentCare'],
      };
    } catch (e) {
      print('Error analyzing image: $e');
      throw Exception('Failed to analyze image: $e');
    }
  }

  Future<Uint8List> _preprocessImage(String imagePath) async {
    // Read image file
    final imageFile = File(imagePath);
    final imageBytes = await imageFile.readAsBytes();
    
    // Decode image
    final image = img.decodeImage(imageBytes);
    if (image == null) {
      throw Exception('Failed to decode image');
    }
    
    // Resize to model input size (224x224 for most models)
    final resizedImage = img.copyResize(image, width: 224, height: 224);
    
    // Convert to RGB if needed
    final rgbImage = img.copyResize(resizedImage, width: 224, height: 224);
    
    // Convert to bytes
    return Uint8List.fromList(img.encodePng(rgbImage));
  }

  Future<Map<String, double>> _runInference(Uint8List imageBytes) async {
    try {
      // This is a placeholder - actual implementation depends on pytorch_lite
      // You'll need to adapt this based on your specific model
      
      // For now, return mock predictions for demonstration
      return _getMockPredictions();
    } catch (e) {
      print('Error running inference: $e');
      return _getMockPredictions();
    }
  }

  Map<String, double> _getMockPredictions() {
    // Mock predictions for demonstration
    // In real implementation, this would come from the model
    return {
      'طبيعي': 0.15,
      'سرطان الجلد': 0.05,
      'الصدفية': 0.25,
      'الأكزيما': 0.35,
      'التهاب الجلد التماسي': 0.10,
      'الوردية': 0.05,
      'حب الشباب': 0.03,
      'الثآليل': 0.01,
      'الفطريات الجلدية': 0.01,
      'البهاق': 0.00,
    };
  }

  Map<String, dynamic> _getTopPrediction(Map<String, double> predictions) {
    String topClass = '';
    double topConfidence = 0.0;
    
    predictions.forEach((className, confidence) {
      if (confidence > topConfidence) {
        topConfidence = confidence;
        topClass = className;
      }
    });
    
    return {
      'className': topClass,
      'confidence': topConfidence,
    };
  }

  Map<String, dynamic> _getDiseaseInfo(String diseaseName) {
    return _diseaseInfo[diseaseName] ?? _diseaseInfo['طبيعي']!;
  }

  List<String> get diseaseClasses => _diseaseClasses;
  
  Map<String, Map<String, dynamic>> get diseaseInfo => _diseaseInfo;

  // Get disease statistics
  Map<String, int> getDiseaseStatistics(List<String> diagnoses) {
    final stats = <String, int>{};
    
    for (String disease in _diseaseClasses) {
      stats[disease] = 0;
    }
    
    for (String diagnosis in diagnoses) {
      if (stats.containsKey(diagnosis)) {
        stats[diagnosis] = stats[diagnosis]! + 1;
      }
    }
    
    return stats;
  }

  // Validate image for analysis
  bool isValidImageForAnalysis(String imagePath) {
    try {
      final file = File(imagePath);
      if (!file.existsSync()) return false;
      
      final extension = imagePath.toLowerCase().split('.').last;
      return ['jpg', 'jpeg', 'png', 'bmp'].contains(extension);
    } catch (e) {
      return false;
    }
  }

  // Get confidence level description
  String getConfidenceDescription(double confidence) {
    if (confidence >= 0.9) return 'ثقة عالية جداً';
    if (confidence >= 0.8) return 'ثقة عالية';
    if (confidence >= 0.7) return 'ثقة متوسطة';
    if (confidence >= 0.6) return 'ثقة منخفضة';
    return 'ثقة منخفضة جداً';
  }

  @override
  void onClose() {
    // Clean up resources
    _model = null;
    _isModelLoaded = false;
    super.onClose();
  }
}