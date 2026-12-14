class CompanyRole {
  final String roleCode;
  final String roleName;

  const CompanyRole({
    required this.roleCode,
    required this.roleName,
  });

  factory CompanyRole.fromJson(Map<String, dynamic> json) {
    return CompanyRole(
      roleCode: json['role_code'] as String? ?? '',
      roleName: json['role_name'] as String? ?? '',
    );
  }
}

class CompanyUser {
  final String id;
  final String fullName;
  final String? phone;
  final bool isActive;
  final List<CompanyRole> roles;

  const CompanyUser({
    required this.id,
    required this.fullName,
    this.phone,
    required this.isActive,
    required this.roles,
  });

  factory CompanyUser.fromJson(Map<String, dynamic> json) {
    final records = json['user_roles'] as List? ?? [];

    final roles = records
        .whereType<Map>()
        .map((record) {
          final roleData = record['role'];

          if (roleData is Map) {
            return CompanyRole.fromJson(
              Map<String, dynamic>.from(roleData),
            );
          }

          return null;
        })
        .whereType<CompanyRole>()
        .toList();

    return CompanyUser(
      id: json['id'] as String,
      fullName: json['full_name'] as String? ?? 'User',
      phone: json['phone'] as String?,
      isActive: json['is_active'] == true,
      roles: roles,
    );
  }

  CompanyRole? get primaryRole {
    if (roles.isEmpty) return null;
    return roles.first;
  }

  bool hasRole(String roleCode) {
    return roles.any((role) => role.roleCode == roleCode);
  }
}
