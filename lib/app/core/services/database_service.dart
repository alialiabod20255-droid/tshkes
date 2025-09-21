import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../app/data/models/patient_model.dart';
import '../../../app/data/models/diagnosis_model.dart';

class DatabaseService extends GetxService {
  static const String PATIENTS_BOX = 'patients';
  static const String DIAGNOSES_BOX = 'diagnoses';
  static const String SETTINGS_BOX = 'settings';

  late Box<PatientModel> _patientsBox;
  late Box<DiagnosisModel> _diagnosesBox;
  late Box _settingsBox;

  Future<DatabaseService> init() async {
    // Open Hive boxes
    _patientsBox = await Hive.openBox<PatientModel>(PATIENTS_BOX);
    _diagnosesBox = await Hive.openBox<DiagnosisModel>(DIAGNOSES_BOX);
    _settingsBox = await Hive.openBox(SETTINGS_BOX);
    
    return this;
  }

  // Patient Operations
  Future<void> addPatient(PatientModel patient) async {
    await _patientsBox.put(patient.id, patient);
  }

  Future<void> updatePatient(PatientModel patient) async {
    await _patientsBox.put(patient.id, patient);
  }

  Future<void> deletePatient(String patientId) async {
    await _patientsBox.delete(patientId);
    // Also delete related diagnoses
    final diagnoses = getDiagnosesByPatient(patientId);
    for (var diagnosis in diagnoses) {
      await _diagnosesBox.delete(diagnosis.id);
    }
  }

  PatientModel? getPatient(String patientId) {
    return _patientsBox.get(patientId);
  }

  List<PatientModel> getAllPatients() {
    return _patientsBox.values.where((patient) => patient.isActive).toList();
  }

  List<PatientModel> searchPatients(String query) {
    return _patientsBox.values
        .where((patient) => 
            patient.isActive &&
            (patient.name.toLowerCase().contains(query.toLowerCase()) ||
             patient.nationalId.contains(query) ||
             patient.medicalFileNumber.contains(query) ||
             patient.phone.contains(query)))
        .toList();
  }

  // Diagnosis Operations
  Future<void> addDiagnosis(DiagnosisModel diagnosis) async {
    await _diagnosesBox.put(diagnosis.id, diagnosis);
  }

  Future<void> updateDiagnosis(DiagnosisModel diagnosis) async {
    await _diagnosesBox.put(diagnosis.id, diagnosis);
  }

  Future<void> deleteDiagnosis(String diagnosisId) async {
    await _diagnosesBox.delete(diagnosisId);
  }

  DiagnosisModel? getDiagnosis(String diagnosisId) {
    return _diagnosesBox.get(diagnosisId);
  }

  List<DiagnosisModel> getAllDiagnoses() {
    return _diagnosesBox.values.toList();
  }

  List<DiagnosisModel> getDiagnosesByPatient(String patientId) {
    return _diagnosesBox.values
        .where((diagnosis) => diagnosis.patientId == patientId)
        .toList();
  }

  List<DiagnosisModel> getRecentDiagnoses({int limit = 10}) {
    final diagnoses = _diagnosesBox.values.toList();
    diagnoses.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return diagnoses.take(limit).toList();
  }

  List<DiagnosisModel> getDiagnosesByStatus(String status) {
    return _diagnosesBox.values
        .where((diagnosis) => diagnosis.status == status)
        .toList();
  }

  List<DiagnosisModel> getDiagnosesByDateRange(DateTime start, DateTime end) {
    return _diagnosesBox.values
        .where((diagnosis) => 
            diagnosis.createdAt.isAfter(start) && 
            diagnosis.createdAt.isBefore(end))
        .toList();
  }

  // Settings Operations
  Future<void> saveSetting(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  T? getSetting<T>(String key, {T? defaultValue}) {
    return _settingsBox.get(key, defaultValue: defaultValue) as T?;
  }

  Future<void> deleteSetting(String key) async {
    await _settingsBox.delete(key);
  }

  // Statistics
  Map<String, int> getPatientStatistics() {
    final patients = getAllPatients();
    final maleCount = patients.where((p) => p.gender == 'ذكر').length;
    final femaleCount = patients.where((p) => p.gender == 'أنثى').length;
    
    return {
      'total': patients.length,
      'male': maleCount,
      'female': femaleCount,
    };
  }

  Map<String, int> getDiagnosisStatistics() {
    final diagnoses = getAllDiagnoses();
    final pendingCount = diagnoses.where((d) => d.status == 'pending').length;
    final confirmedCount = diagnoses.where((d) => d.status == 'confirmed').length;
    final rejectedCount = diagnoses.where((d) => d.status == 'rejected').length;
    
    return {
      'total': diagnoses.length,
      'pending': pendingCount,
      'confirmed': confirmedCount,
      'rejected': rejectedCount,
    };
  }

  Map<String, int> getDiseaseStatistics() {
    final diagnoses = getAllDiagnoses();
    final diseaseCount = <String, int>{};
    
    for (var diagnosis in diagnoses) {
      diseaseCount[diagnosis.diseaseName] = 
          (diseaseCount[diagnosis.diseaseName] ?? 0) + 1;
    }
    
    return diseaseCount;
  }

  // Data Export/Import
  Map<String, dynamic> exportAllData() {
    return {
      'patients': _patientsBox.values.map((p) => p.toJson()).toList(),
      'diagnoses': _diagnosesBox.values.map((d) => d.toJson()).toList(),
      'settings': _settingsBox.toMap(),
      'exportDate': DateTime.now().toIso8601String(),
    };
  }

  Future<void> importData(Map<String, dynamic> data) async {
    // Clear existing data
    await _patientsBox.clear();
    await _diagnosesBox.clear();
    
    // Import patients
    if (data['patients'] != null) {
      for (var patientData in data['patients']) {
        final patient = PatientModel.fromJson(patientData);
        await _patientsBox.put(patient.id, patient);
      }
    }
    
    // Import diagnoses
    if (data['diagnoses'] != null) {
      for (var diagnosisData in data['diagnoses']) {
        final diagnosis = DiagnosisModel.fromJson(diagnosisData);
        await _diagnosesBox.put(diagnosis.id, diagnosis);
      }
    }
    
    // Import settings
    if (data['settings'] != null) {
      for (var entry in data['settings'].entries) {
        await _settingsBox.put(entry.key, entry.value);
      }
    }
  }

  // Cleanup
  Future<void> clearAllData() async {
    await _patientsBox.clear();
    await _diagnosesBox.clear();
    await _settingsBox.clear();
  }

  Future<void> closeBoxes() async {
    await _patientsBox.close();
    await _diagnosesBox.close();
    await _settingsBox.close();
  }
}