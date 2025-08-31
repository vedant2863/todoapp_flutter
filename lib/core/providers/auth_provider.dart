import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

// Provider for Supabase client
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

// Auth notifier
class AuthNotifier extends StateNotifier<User?> {
  AuthNotifier(this._ref)
    : super(_ref.read(supabaseClientProvider).auth.currentUser);

  // Reference to the provider
  final Ref _ref;

  // Sign up a new user
  Future<String?> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await _ref
          .read(supabaseClientProvider)
          .auth
          .signUp(email: email, password: password, data: {'name': name});

      if (response.user != null) {
        state = response.user;
        return null;
      } else {
        return 'Sign up failed';
      }
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'Unexpected error: $e';
    }
  }

  /// Sign in an existing user
  Future<String?> signIn(String email, String password) async {
    try {
      final response = await _ref
          .read(supabaseClientProvider)
          .auth
          .signInWithPassword(email: email, password: password);

      if (response.user != null) {
        state = response.user;
        return null;
      } else {
        return 'Sign in failed';
      }
    } on AuthException catch (e) {
      return e.message;
    } catch (e) {
      return 'Unexpected error: $e';
    }
  }

  // Sign out the current user
  Future<void> signOut() async {
    await _ref.read(supabaseClientProvider).auth.signOut();
    state = null;
  }
}

// Auth provider
final authProvider = StateNotifierProvider<AuthNotifier, User?>((ref) {
  return AuthNotifier(ref);
});
