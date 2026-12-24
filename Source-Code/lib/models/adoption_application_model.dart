/// Status of an adoption application.
enum ApplicationStatus { submitted, underReview, approved, rejected }

/// Domain model representing a user's pet adoption application & questionnaire.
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
    this.applicantAge = 0,
    this.applicantPhone = '',
    this.applicantAddress = '',
    this.petCareExperience = '',
    this.familyDetails = '',
    this.homeType = '',
    this.hasSafeEnvironment = false,
    this.hasLandlordApproval = true,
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
  final int applicantAge;
  final String applicantPhone;
  final String applicantAddress;
  final String petCareExperience;
  final String familyDetails;
  final String homeType;
  final bool hasSafeEnvironment;
  final bool hasLandlordApproval;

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
      applicantAge: json['applicantAge'] as int? ?? 0,
      applicantPhone: json['applicantPhone'] as String? ?? '',
      applicantAddress: json['applicantAddress'] as String? ?? '',
      petCareExperience: json['petCareExperience'] as String? ?? '',
      familyDetails: json['familyDetails'] as String? ?? '',
      homeType: json['homeType'] as String? ?? '',
      hasSafeEnvironment: json['hasSafeEnvironment'] as bool? ?? false,
      hasLandlordApproval: json['hasLandlordApproval'] as bool? ?? true,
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
      'applicantAge': applicantAge,
      'applicantPhone': applicantPhone,
      'applicantAddress': applicantAddress,
      'petCareExperience': petCareExperience,
      'familyDetails': familyDetails,
      'homeType': homeType,
      'hasSafeEnvironment': hasSafeEnvironment,
      'hasLandlordApproval': hasLandlordApproval,
    };
  }
}
