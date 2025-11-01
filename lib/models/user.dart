// Model người dùng
class User {
  final String id;
  final String name;
  final String email;
  final String? avatarUrl;
  final UserRole role;
  final String? phone;
  final String? address;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.role,
    this.phone,
    this.address,
  });

  bool get isAdmin => role == UserRole.admin;
  bool get isCustomer => role == UserRole.customer;

  // Copy with
  User copyWith({
    String? id,
    String? name,
    String? email,
    String? avatarUrl,
    UserRole? role,
    String? phone,
    String? address,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      role: role ?? this.role,
      phone: phone ?? this.phone,
      address: address ?? this.address,
    );
  }
}

// Enum vai trò người dùng
enum UserRole {
  customer,  // Khách hàng
  admin,     // Quản trị viên
}

extension UserRoleExtension on UserRole {
  String get displayText {
    switch (this) {
      case UserRole.customer:
        return 'Khách hàng';
      case UserRole.admin:
        return 'Quản trị viên';
    }
  }
}