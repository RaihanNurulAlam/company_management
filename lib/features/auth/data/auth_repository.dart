import 'package:supabase_flutter/supabase_flutter.dart';

import '../domain/company_user.dart';

class AuthRepository {
  final SupabaseClient _client;

  AuthRepository(this._client);

  // LOGIN
  Future<void> signIn({
    required String email,
    required String password,
  }) async {
    await _client.auth.signInWithPassword(
      email: email.trim(),
      password: password,
    );
  }

  // GET USER PROFILE + ROLES
  Future<CompanyUser?> getCurrentUserProfile(
    String userId,
  ) async {
    final response = await _client.from('profiles').select('''
          id,
          full_name,
          phone,
          is_active,
          user_roles (
            id,
            role:roles (
              role_code,
              role_name
            )
          )
        ''').eq('id', userId).maybeSingle();

    if (response == null) {
      return null;
    }

    return CompanyUser.fromJson(response);
  }

  // LOGOUT
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  // CURRENT USER
  User? get currentUser {
    return _client.auth.currentUser;
  }

  // CURRENT SESSION
  Session? get currentSession {
    return _client.auth.currentSession;
  }

  // AUTH STATE STREAM
  Stream<AuthState> get authStateChanges {
    return _client.auth.onAuthStateChange;
  }
}
