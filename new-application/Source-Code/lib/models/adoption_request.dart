/// Status of an adoption request.
enum RequestStatus { pending, approved, rejected }

/// An adoption request submitted by an adopter for a pet.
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
}
