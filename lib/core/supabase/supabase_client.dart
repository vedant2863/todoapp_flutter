import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

// Supabase configuration
class SupabaseConfig {
  static String supabaseUrl = dotenv.env['SUPABASE_URL']!;
  static String supabaseKey = dotenv.env['SUPABASE_KEY']!;

  static Future<void> init() async {
    await Supabase.initialize(url: supabaseUrl, anonKey: supabaseKey);
  }
}
