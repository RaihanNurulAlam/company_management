class UserProfile {
  final String id;
  final String fullName;
  final bool isActive;
  final List<UserRole> roles;

  const UserProfile({
    required this.id,
    required this.fullName,
    required this.isActive,
    required this.roles,
  });

  factory UserProfile.fromMap(
    Map<String, dynamic> map,
    List<UserRole> roles,
  ) {
    return UserProfile(
      id: map['id'] as String,
      fullName: map['full_name'] as String? ?? 'User',
      isActive: map['is_active'] as bool? ?? false,
      roles: roles,
    );
  }

  bool hasRole(String roleCode) {
    return roles.any((role) => role.roleCode == roleCode);
  }

  bool get isAdmin => hasRole('super_admin') || hasRole('admin');

  String get primaryRole =>
      roles.isNotEmpty ? roles.first.roleCode : 'employee';
}

class UserRole {
  final String roleCode;
  final String roleName;

  const UserRole({
    required this.roleCode,
    required this.roleName,
  });

  factory UserRole.fromMap(Map<String, dynamic> map) {
    return UserRole(
      roleCode: map['role_code'] as String,
      roleName: map['role_name'] as String,
    );
  }
}
