class SupabaseKeys {
  static const String _defaultUrl = 'https://lejuqdwwwjuqpnoxqqag.supabase.co';
  static const String _defaultAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImxlanVxZHd3d2p1cXBub3hxcWFnIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTI1NTk2NTAsImV4cCI6MjA2ODEzNTY1MH0.RKdT8dgNxx6-Hw5qQga4GSmpx6lj-0a7sHkNXGGzpS8';

  static const String url =
      String.fromEnvironment('SUPABASE_URL', defaultValue: _defaultUrl);
  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY',
      defaultValue: _defaultAnonKey);

  static const String redirectScheme = String.fromEnvironment(
    'SUPABASE_REDIRECT_SCHEME',
    defaultValue: 'io.supabase.flutter',
  );

  static const String redirectHost = String.fromEnvironment(
    'SUPABASE_REDIRECT_HOST',
    defaultValue: 'login-callback',
  );

  static String get redirectUrl => '$redirectScheme://$redirectHost/';
}
