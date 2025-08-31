import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:todoapp/core/providers/auth_provider.dart';
import 'package:todoapp/core/providers/theme_provider.dart';
import 'package:todoapp/core/router/app_router.dart';
import 'package:todoapp/core/theme/app_theme.dart';

// Main application widget
class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the theme mode
    final themeMode = ref.watch(themeModeProvider);
    // Watch the auth state
    final authState = ref.watch(authProvider);

    // Return the MaterialApp widget
    return MaterialApp(
      title: 'Todo',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode == ThemeMode.dark ? ThemeMode.dark : ThemeMode.light,
      initialRoute: authState != null ? AppRoutes.todos : AppRoutes.welcome,
      routes: AppRoutes.routes,
    );
  }
}
