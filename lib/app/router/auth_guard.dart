class AuthGuard {
  static String? redirect({
    required bool isAuthenticated,
    required String location,
  }) {
    final isLogin = location == '/login';
    final isSplash = location == '/splash';

    // Pengguna belum login:
    // arahkan semua halaman terlindungi ke Login.
    if (!isAuthenticated && !isLogin) {
      return '/login';
    }

    // Pengguna sudah login:
    // jangan biarkan kembali ke Login atau Splash.
    if (isAuthenticated && (isLogin || isSplash)) {
      return '/dashboard';
    }

    return null;
  }
}
