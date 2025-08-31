import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:todoapp/app.dart';
import 'package:todoapp/core/supabase/supabase_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load .env
  await dotenv.load(fileName: ".env");

  // Initialize Supabase once
  await SupabaseConfig.init();

  runApp(const ProviderScope(child: MyApp()));
}
