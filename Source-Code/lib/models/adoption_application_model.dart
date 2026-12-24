/// Status of an adoption application.
enum ApplicationStatus { submitted, underReview, approved, rejected }

/// Domain model representing a user's pet adoption application.
class AdoptionApplicationModel {
  const AdoptionApplicationModel({
    required this.id,
    required this.petId,
    required this.petName,
    required this.userId,
    required this.shelterId,
    required this.applicantName,
    required this.applicantEmail,
    required this.notes,
    required this.status,
    required this.createdAtIso,
  });

  final String id;
  final String petId;
  final String petName;
  final String userId;
  final String shelterId;
  final String applicantName;
  final String applicantEmail;
  final String notes;
  final ApplicationStatus status;
  final String createdAtIso;

  factory AdoptionApplicationModel.fromJson(Map<String, dynamic> json) {
    return AdoptionApplicationModel(
      id: json['id'] as String? ?? '',
      petId: json['petId'] as String? ?? '',
      petName: json['petName'] as String? ?? '',
      userId: json['userId'] as String? ?? '',
      shelterId: json['shelterId'] as String? ?? '',
      applicantName: json['applicantName'] as String? ?? '',
      applicantEmail: json['applicantEmail'] as String? ?? '',
      notes: json['notes'] as String? ?? '',
      status: ApplicationStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => ApplicationStatus.submitted,
      ),
      createdAtIso: json['createdAtIso'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'petId': petId,
      'petName': petName,
      'userId': userId,
      'shelterId': shelterId,
      'applicantName': applicantName,
      'applicantEmail': applicantEmail,
      'notes': notes,
      'status': status.name,
      'createdAtIso': createdAtIso,
    };
  }
}
