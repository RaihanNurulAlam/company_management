class SupabaseConfig {
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: '',
  );

  static const String publishableKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
    defaultValue: '',
  );

  static bool get isConfigured {
    return url.isNotEmpty && publishableKey.isNotEmpty;
  }

  static void validate() {
    if (!isConfigured) {
      throw Exception(
        'Konfigurasi Supabase belum lengkap. '
        'Periksa SUPABASE_URL dan SUPABASE_PUBLISHABLE_KEY.',
      );
    }
  }
}
