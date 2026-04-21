import 'package:supabase_flutter/supabase_flutter.dart';
import '../utils/constants.dart';

class SupabaseConfig {
  static final SupabaseConfig _instance = SupabaseConfig._internal();

  factory SupabaseConfig() {
    return _instance;
  }

  SupabaseConfig._internal();

  static Future<void> initialize() async {
    await Supabase.initialize(
      url: supabaseUrl,
      anonKey: supabaseAnonKey,
    );
  }

  static SupabaseClient get client => Supabase.instance.client;

  static GoTrueClient get auth => Supabase.instance.client.auth;

  static RealtimeClient get realtime => Supabase.instance.client.realtime;
}
