import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../dashboard/presentation/dashboard_page.dart';
import 'pages/login_page.dart';
import 'providers/auth_provider.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authUser = ref.watch(currentAuthUserProvider);

    if (authUser == null) {
      return const LoginPage();
    }

    final profile = ref.watch(currentProfileProvider);

    return profile.when(
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stack) => _AuthError(
        message: error.toString(),
        onRetry: () {
          ref.invalidate(authProfileProvider(authUser.id));
        },
        onLogout: () {
          ref.read(authRepositoryProvider).signOut();
        },
      ),
      data: (user) {
        if (user == null || !user.isActive || user.roles.isEmpty) {
          return _AccessDenied(
            onLogout: () {
              ref.read(authRepositoryProvider).signOut();
            },
          );
        }

        return const DashboardPage();
      },
    );
  }
}

class _AuthError extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final VoidCallback onLogout;

  const _AuthError({
    required this.message,
    required this.onRetry,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.cloud_off_outlined, size: 48),
              const SizedBox(height: 16),
              const Text(
                'Gagal Memuat Profil',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: onRetry,
                child: const Text('Coba Lagi'),
              ),
              TextButton(
                onPressed: onLogout,
                child: const Text('Keluar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccessDenied extends StatelessWidget {
  final VoidCallback onLogout;

  const _AccessDenied({
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_outline, size: 48),
            const SizedBox(height: 16),
            const Text(
              'Akses Ditolak',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Akun tidak aktif atau belum memiliki role.',
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: onLogout,
              child: const Text('Keluar'),
            ),
          ],
        ),
      ),
    );
  }
}
