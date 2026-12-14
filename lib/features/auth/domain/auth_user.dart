class UserRole {
  final String roleCode;
  final String roleName;

  const UserRole({
    required this.roleCode,
    required this.roleName,
  });

  factory UserRole.fromJson(Map<String, dynamic> json) {
    return UserRole(
      roleCode: json['role_code'] as String,
      roleName: json['role_name'] as String,
    );
  }
}

class AuthUser {
  final String id;
  final String fullName;
  final String? phone;
  final bool isActive;
  final List<UserRole> roles;

  const AuthUser({
    required this.id,
    required this.fullName,
    this.phone,
    required this.isActive,
    required this.roles,
  });

  factory AuthUser.fromJson(Map<String, dynamic> json) {
    final roleRecords = json['user_roles'] as List? ?? [];

    final roles = roleRecords
        .where((item) => item['role'] != null)
        .map(
          (item) => UserRole.fromJson(
            Map<String, dynamic>.from(item['role']),
          ),
        )
        .toList();

    return AuthUser(
      id: json['id'] as String,
      fullName: json['full_name'] as String,
      phone: json['phone'] as String?,
      isActive: json['is_active'] == true,
      roles: roles,
    );
  }

  UserRole? get primaryRole => roles.isEmpty ? null : roles.first;

  bool hasRole(String roleCode) {
    return roles.any((role) => role.roleCode == roleCode);
  }
}
