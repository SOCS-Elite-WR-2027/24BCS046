/// Domain model representing a pet vaccination record.
class VaccinationRecordModel {
  const VaccinationRecordModel({
    required this.id,
    required this.petId,
    required this.vaccineName,
    required this.administeredDateIso,
    required this.nextDueDateIso,
    required this.clinicName,
  });

  final String id;
  final String petId;
  final String vaccineName;
  final String administeredDateIso;
  final String nextDueDateIso;
  final String clinicName;

  factory VaccinationRecordModel.fromJson(Map<String, dynamic> json) {
    return VaccinationRecordModel(
      id: json['id'] as String? ?? '',
      petId: json['petId'] as String? ?? '',
      vaccineName: json['vaccineName'] as String? ?? '',
      administeredDateIso: json['administeredDateIso'] as String? ?? '',
      nextDueDateIso: json['nextDueDateIso'] as String? ?? '',
      clinicName: json['clinicName'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'petId': petId,
      'vaccineName': vaccineName,
      'administeredDateIso': administeredDateIso,
      'nextDueDateIso': nextDueDateIso,
      'clinicName': clinicName,
    };
  }
}
