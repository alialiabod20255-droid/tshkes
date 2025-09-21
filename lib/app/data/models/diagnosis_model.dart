import 'package:hive/hive.dart';

part 'diagnosis_model.g.dart';

@HiveType(typeId: 1)
class DiagnosisModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String patientId;

  @HiveField(2)
  String imagePath;

  @HiveField(3)
  String diseaseName;

  @HiveField(4)
  double confidence;

  @HiveField(5)
  String severity;

  @HiveField(6)
  String description;

  @HiveField(7)
  List<String> symptoms;

  @HiveField(8)
  List<String> recommendations;

  @HiveField(9)
  String? doctorNotes;

  @HiveField(10)
  DateTime createdAt;

  @HiveField(11)
  DateTime updatedAt;

  @HiveField(12)
  bool isReviewed;

  @HiveField(13)
  String? reviewedBy;

  @HiveField(14)
  DateTime? reviewedAt;

  @HiveField(15)
  Map<String, double> allPredictions;

  @HiveField(16)
  String status; // pending, confirmed, rejected

  @HiveField(17)
  List<String> treatmentPlan;

  @HiveField(18)
  String? followUpDate;

  @HiveField(19)
  bool requiresUrgentCare;

  @HiveField(20)
  String? referralSpecialist;

  DiagnosisModel({
    required this.id,
    required this.patientId,
    required this.imagePath,
    required this.diseaseName,
    required this.confidence,
    required this.severity,
    required this.description,
    required this.symptoms,
    required this.recommendations,
    this.doctorNotes,
    required this.createdAt,
    required this.updatedAt,
    this.isReviewed = false,
    this.reviewedBy,
    this.reviewedAt,
    required this.allPredictions,
    this.status = 'pending',
    required this.treatmentPlan,
    this.followUpDate,
    this.requiresUrgentCare = false,
    this.referralSpecialist,
  });

  // Get confidence percentage
  String get confidencePercentage => '${(confidence * 100).toStringAsFixed(1)}%';

  // Get severity color
  String get severityColor {
    switch (severity.toLowerCase()) {
      case 'mild':
        return '#10B981'; // Green
      case 'moderate':
        return '#F59E0B'; // Yellow
      case 'severe':
        return '#EF4444'; // Red
      case 'critical':
        return '#991B1B'; // Dark Red
      default:
        return '#6B7280'; // Gray
    }
  }

  // Get status color
  String get statusColor {
    switch (status.toLowerCase()) {
      case 'confirmed':
        return '#10B981'; // Green
      case 'pending':
        return '#F59E0B'; // Yellow
      case 'rejected':
        return '#EF4444'; // Red
      default:
        return '#6B7280'; // Gray
    }
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'patientId': patientId,
      'imagePath': imagePath,
      'diseaseName': diseaseName,
      'confidence': confidence,
      'severity': severity,
      'description': description,
      'symptoms': symptoms,
      'recommendations': recommendations,
      'doctorNotes': doctorNotes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isReviewed': isReviewed,
      'reviewedBy': reviewedBy,
      'reviewedAt': reviewedAt?.toIso8601String(),
      'allPredictions': allPredictions,
      'status': status,
      'treatmentPlan': treatmentPlan,
      'followUpDate': followUpDate,
      'requiresUrgentCare': requiresUrgentCare,
      'referralSpecialist': referralSpecialist,
    };
  }

  // Create from JSON
  factory DiagnosisModel.fromJson(Map<String, dynamic> json) {
    return DiagnosisModel(
      id: json['id'],
      patientId: json['patientId'],
      imagePath: json['imagePath'],
      diseaseName: json['diseaseName'],
      confidence: json['confidence'].toDouble(),
      severity: json['severity'],
      description: json['description'],
      symptoms: List<String>.from(json['symptoms']),
      recommendations: List<String>.from(json['recommendations']),
      doctorNotes: json['doctorNotes'],
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      isReviewed: json['isReviewed'] ?? false,
      reviewedBy: json['reviewedBy'],
      reviewedAt: json['reviewedAt'] != null 
          ? DateTime.parse(json['reviewedAt']) 
          : null,
      allPredictions: Map<String, double>.from(json['allPredictions']),
      status: json['status'] ?? 'pending',
      treatmentPlan: List<String>.from(json['treatmentPlan']),
      followUpDate: json['followUpDate'],
      requiresUrgentCare: json['requiresUrgentCare'] ?? false,
      referralSpecialist: json['referralSpecialist'],
    );
  }

  // Copy with method
  DiagnosisModel copyWith({
    String? id,
    String? patientId,
    String? imagePath,
    String? diseaseName,
    double? confidence,
    String? severity,
    String? description,
    List<String>? symptoms,
    List<String>? recommendations,
    String? doctorNotes,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isReviewed,
    String? reviewedBy,
    DateTime? reviewedAt,
    Map<String, double>? allPredictions,
    String? status,
    List<String>? treatmentPlan,
    String? followUpDate,
    bool? requiresUrgentCare,
    String? referralSpecialist,
  }) {
    return DiagnosisModel(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      imagePath: imagePath ?? this.imagePath,
      diseaseName: diseaseName ?? this.diseaseName,
      confidence: confidence ?? this.confidence,
      severity: severity ?? this.severity,
      description: description ?? this.description,
      symptoms: symptoms ?? this.symptoms,
      recommendations: recommendations ?? this.recommendations,
      doctorNotes: doctorNotes ?? this.doctorNotes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isReviewed: isReviewed ?? this.isReviewed,
      reviewedBy: reviewedBy ?? this.reviewedBy,
      reviewedAt: reviewedAt ?? this.reviewedAt,
      allPredictions: allPredictions ?? this.allPredictions,
      status: status ?? this.status,
      treatmentPlan: treatmentPlan ?? this.treatmentPlan,
      followUpDate: followUpDate ?? this.followUpDate,
      requiresUrgentCare: requiresUrgentCare ?? this.requiresUrgentCare,
      referralSpecialist: referralSpecialist ?? this.referralSpecialist,
    );
  }

  @override
  String toString() {
    return 'DiagnosisModel(id: $id, patientId: $patientId, diseaseName: $diseaseName, confidence: $confidence)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DiagnosisModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}