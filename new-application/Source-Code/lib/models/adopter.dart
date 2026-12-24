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

  bool get isComplete => fullName.trim().isNotEmpty && email.trim().isNotEmpty && phone.trim().isNotEmpty;

  Adopter copyWith({
    String? fullName,
    String? email,
    String? phone,
    String? address,
    String? housingType,
    bool? hasOtherPets,
    String? notes,
  }) {
    return Adopter(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      housingType: housingType ?? this.housingType,
      hasOtherPets: hasOtherPets ?? this.hasOtherPets,
      notes: notes ?? this.notes,
    );
  }

  Map<String, dynamic> toJson() => {
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'address': address,
        'housingType': housingType,
        'hasOtherPets': hasOtherPets,
        'notes': notes,
      };

  factory Adopter.fromJson(Map<String, dynamic> json) => Adopter(
        fullName: (json['fullName'] ?? '') as String,
        email: (json['email'] ?? '') as String,
        phone: (json['phone'] ?? '') as String,
        address: (json['address'] ?? '') as String,
        housingType: (json['housingType'] ?? 'House') as String,
        hasOtherPets: (json['hasOtherPets'] ?? false) as bool,
        notes: (json['notes'] ?? '') as String,
      );
}
