/// Local adopter registration/profile data.
class Adopter {
  const Adopter({
    this.fullName = '',
    this.email = '',
    this.phone = '',
    this.address = '',
    this.housingType = 'House',
    this.hasOtherPets = false,
    this.notes = '',
  });

  final String fullName;
  final String email;
  final String phone;
  final String address;
  final String housingType;
  final bool hasOtherPets;
  final String notes;

  bool get isComplete => fullName.trim().isNotEmpty && email.trim().isNotEmpty;
}
