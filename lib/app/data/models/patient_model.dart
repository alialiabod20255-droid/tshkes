import 'package:hive/hive.dart';

part 'patient_model.g.dart';

@HiveType(typeId: 0)
class PatientModel extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String name;

  @HiveField(2)
  int age;

  @HiveField(3)
  String gender;

  @HiveField(4)
  String phone;

  @HiveField(5)
  String email;

  @HiveField(6)
  String nationalId;

  @HiveField(7)
  String medicalFileNumber;

  @HiveField(8)
  String address;

  @HiveField(9)
  String emergencyContact;

  @HiveField(10)
  String emergencyPhone;

  @HiveField(11)
  List<String> allergies;

  @HiveField(12)
  List<String> medications;

  @HiveField(13)
  List<String> medicalHistory;

  @HiveField(14)
  String bloodType;

  @HiveField(15)
  double height;

  @HiveField(16)
  double weight;

  @HiveField(17)
  DateTime dateOfBirth;

  @HiveField(18)
  DateTime createdAt;

  @HiveField(19)
  DateTime updatedAt;

  @HiveField(20)
  String? profileImage;

  @HiveField(21)
  bool isActive;

  @HiveField(22)
  String? notes;

  PatientModel({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.phone,
    required this.email,
    required this.nationalId,
    required this.medicalFileNumber,
    required this.address,
    required this.emergencyContact,
    required this.emergencyPhone,
    required this.allergies,
    required this.medications,
    required this.medicalHistory,
    required this.bloodType,
    required this.height,
    required this.weight,
    required this.dateOfBirth,
    required this.createdAt,
    required this.updatedAt,
    this.profileImage,
    this.isActive = true,
    this.notes,
  });

  // Calculate BMI
  double get bmi => weight / ((height / 100) * (height / 100));

  // Get BMI category
  String get bmiCategory {
    if (bmi < 18.5) return 'نقص في الوزن';
    if (bmi < 25) return 'وزن طبيعي';
    if (bmi < 30) return 'زيادة في الوزن';
    return 'سمنة';
  }

  // Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'gender': gender,
      'phone': phone,
      'email': email,
      'nationalId': nationalId,
      'medicalFileNumber': medicalFileNumber,
      'address': address,
      'emergencyContact': emergencyContact,
      'emergencyPhone': emergencyPhone,
      'allergies': allergies,
      'medications': medications,
      'medicalHistory': medicalHistory,
      'bloodType': bloodType,
      'height': height,
      'weight': weight,
      'dateOfBirth': dateOfBirth.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'profileImage': profileImage,
      'isActive': isActive,
      'notes': notes,
    };
  }

  // Create from JSON
  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'],
      name: json['name'],
      age: json['age'],
      gender: json['gender'],
      phone: json['phone'],
      email: json['email'],
      nationalId: json['nationalId'],
      medicalFileNumber: json['medicalFileNumber'],
      address: json['address'],
      emergencyContact: json['emergencyContact'],
      emergencyPhone: json['emergencyPhone'],
      allergies: List<String>.from(json['allergies']),
      medications: List<String>.from(json['medications']),
      medicalHistory: List<String>.from(json['medicalHistory']),
      bloodType: json['bloodType'],
      height: json['height'].toDouble(),
      weight: json['weight'].toDouble(),
      dateOfBirth: DateTime.parse(json['dateOfBirth']),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      profileImage: json['profileImage'],
      isActive: json['isActive'] ?? true,
      notes: json['notes'],
    );
  }

  // Copy with method
  PatientModel copyWith({
    String? id,
    String? name,
    int? age,
    String? gender,
    String? phone,
    String? email,
    String? nationalId,
    String? medicalFileNumber,
    String? address,
    String? emergencyContact,
    String? emergencyPhone,
    List<String>? allergies,
    List<String>? medications,
    List<String>? medicalHistory,
    String? bloodType,
    double? height,
    double? weight,
    DateTime? dateOfBirth,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? profileImage,
    bool? isActive,
    String? notes,
  }) {
    return PatientModel(
      id: id ?? this.id,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      nationalId: nationalId ?? this.nationalId,
      medicalFileNumber: medicalFileNumber ?? this.medicalFileNumber,
      address: address ?? this.address,
      emergencyContact: emergencyContact ?? this.emergencyContact,
      emergencyPhone: emergencyPhone ?? this.emergencyPhone,
      allergies: allergies ?? this.allergies,
      medications: medications ?? this.medications,
      medicalHistory: medicalHistory ?? this.medicalHistory,
      bloodType: bloodType ?? this.bloodType,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      profileImage: profileImage ?? this.profileImage,
      isActive: isActive ?? this.isActive,
      notes: notes ?? this.notes,
    );
  }

  @override
  String toString() {
    return 'PatientModel(id: $id, name: $name, age: $age, gender: $gender)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PatientModel && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}