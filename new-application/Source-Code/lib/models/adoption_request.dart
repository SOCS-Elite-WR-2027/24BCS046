enum RequestStatus { pending, approved, rejected }

extension RequestStatusX on RequestStatus {
  String get label => switch (this) {
        RequestStatus.pending => 'Pending',
        RequestStatus.approved => 'Approved',
        RequestStatus.rejected => 'Rejected',
      };
  static RequestStatus fromName(String value) =>
      RequestStatus.values.firstWhere((e) => e.name == value, orElse: () => RequestStatus.pending);
}

class AdoptionRequest {
  const AdoptionRequest({
    required this.id,
    required this.petId,
    required this.petName,
    required this.adopterName,
    required this.adopterEmail,
    required this.adopterPhone,
    required this.message,
    required this.createdAtIso,
    this.status = RequestStatus.pending,
  });

  final String id;
  final String petId;
  final String petName;
  final String adopterName;
  final String adopterEmail;
  final String adopterPhone;
  final String message;
  final String createdAtIso;
  final RequestStatus status;

  AdoptionRequest copyWith({RequestStatus? status}) => AdoptionRequest(
        id: id,
        petId: petId,
        petName: petName,
        adopterName: adopterName,
        adopterEmail: adopterEmail,
        adopterPhone: adopterPhone,
        message: message,
        createdAtIso: createdAtIso,
        status: status ?? this.status,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'petId': petId,
        'petName': petName,
        'adopterName': adopterName,
        'adopterEmail': adopterEmail,
        'adopterPhone': adopterPhone,
        'message': message,
        'createdAtIso': createdAtIso,
        'status': status.name,
      };

  factory AdoptionRequest.fromJson(Map<String, dynamic> json) => AdoptionRequest(
        id: (json['id'] ?? '') as String,
        petId: (json['petId'] ?? '') as String,
        petName: (json['petName'] ?? '') as String,
        adopterName: (json['adopterName'] ?? '') as String,
        adopterEmail: (json['adopterEmail'] ?? '') as String,
        adopterPhone: (json['adopterPhone'] ?? '') as String,
        message: (json['message'] ?? '') as String,
        createdAtIso: (json['createdAtIso'] ?? '') as String,
        status: RequestStatusX.fromName((json['status'] ?? 'pending') as String),
      );
}
