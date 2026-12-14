import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/auth_repository.dart';
import '../../domain/company_user.dart';

// SUPABASE CLIENT
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

// AUTH REPOSITORY
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    ref.watch(supabaseClientProvider),
  );
});

// AUTH STATE
final authStateProvider = StreamProvider<AuthState>((ref) {
  return ref.watch(authRepositoryProvider).authStateChanges;
});

// CURRENT AUTH USER
final currentAuthUserProvider = Provider<User?>((ref) {
  ref.watch(authStateProvider);

  return ref.watch(authRepositoryProvider).currentUser;
});

// USER PROFILE
final authProfileProvider =
    FutureProvider.family<CompanyUser?, String>((ref, userId) {
  return ref.watch(authRepositoryProvider).getCurrentUserProfile(userId);
});

// CURRENT PROFILE
final currentProfileProvider = Provider<AsyncValue<CompanyUser?>>((ref) {
  final user = ref.watch(currentAuthUserProvider);

  if (user == null) {
    return const AsyncData(null);
  }

  return ref.watch(authProfileProvider(user.id));
});

// CURRENT ROLE
final currentRoleProvider = Provider<String?>((ref) {
  final profile = ref.watch(currentProfileProvider);

  return profile.when(
    data: (user) => user?.primaryRole?.roleCode,
    loading: () => null,
    error: (_, __) => null,
  );
});

// ALL USER ROLES
final currentUserRolesProvider = Provider<List<CompanyRole>>((ref) {
  final profile = ref.watch(currentProfileProvider);

  return profile.when(
    data: (user) => user?.roles ?? [],
    loading: () => [],
    error: (_, __) => [],
  );
});
