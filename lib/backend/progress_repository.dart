import 'package:supabase_flutter/supabase_flutter.dart';

class UserProgressRepository {
  UserProgressRepository({SupabaseClient? client})
      : _client = client ?? Supabase.instance.client;

  final SupabaseClient _client;

  Future<void> upsertPageProgress({
    required String pageTitle,
    required double progressPercent,
    Map<String, dynamic>? metadata,
  }) async {
    final user = _client.auth.currentUser;
    if (user == null) {
      return;
    }

    await _client.from('user_progress').upsert({
      'user_id': user.id,
      'page_title': pageTitle,
      'progress_percent': progressPercent,
      'metadata': metadata ?? <String, dynamic>{},
      'last_visited_at': DateTime.now().toIso8601String(),
    }, onConflict: 'user_id,page_title');
  }

  Future<String?> getMostRecentPageTitle() async {
    final user = _client.auth.currentUser;
    if (user == null) {
      return null;
    }

    final data = await _client
        .from('user_progress')
        .select('page_title,last_visited_at')
        .eq('user_id', user.id)
        .order('last_visited_at', ascending: false)
        .limit(1)
        .maybeSingle();

    if (data == null) {
      return null;
    }

    return data['page_title'] as String?;
  }
}
