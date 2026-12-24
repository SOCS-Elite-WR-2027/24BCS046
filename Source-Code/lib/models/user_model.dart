/// Role assigned to a user account.
enum UserRole { adopter, shelterStaff, admin }

/// Domain model representing an application user.
class UserModel {
  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.phone = '',
    this.city = '',
  });

  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String phone;
  final String city;

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: UserRole.values.firstWhere(
        (e) => e.name == json['role'],
        orElse: () => UserRole.adopter,
      ),
      phone: json['phone'] as String? ?? '',
      city: json['city'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role.name,
      'phone': phone,
      'city': city,
    };
  }
}
