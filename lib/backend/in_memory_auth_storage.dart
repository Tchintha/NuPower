import 'package:supabase_flutter/supabase_flutter.dart';

class InMemoryLocalStorage extends LocalStorage {
  const InMemoryLocalStorage();

  static String? _persistedSession;

  @override
  Future<void> initialize() async {}

  @override
  Future<String?> accessToken() async => _persistedSession;

  @override
  Future<bool> hasAccessToken() async => _persistedSession != null;

  @override
  Future<void> persistSession(String persistSessionString) async {
    _persistedSession = persistSessionString;
  }

  @override
  Future<void> removePersistedSession() async {
    _persistedSession = null;
  }
}

class InMemoryGotrueAsyncStorage extends GotrueAsyncStorage {
  const InMemoryGotrueAsyncStorage();

  static final Map<String, String> _values = <String, String>{};

  @override
  Future<String?> getItem({required String key}) async => _values[key];

  @override
  Future<void> removeItem({required String key}) async {
    _values.remove(key);
  }

  @override
  Future<void> setItem({required String key, required String value}) async {
    _values[key] = value;
  }
}
