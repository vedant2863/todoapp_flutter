import 'package:flutter/material.dart';
import 'package:todoapp/features/auth/presentation/sign_in_screen.dart';
import 'package:todoapp/features/auth/presentation/sign_up_screen.dart';
import 'package:todoapp/features/auth/presentation/welcome_screen.dart';
import 'package:todoapp/features/todos/presentation/todo_screen.dart';

// App routes
class AppRoutes {
  static const welcome = '/';
  static const signin = '/signin';
  static const signup = '/signup';
  static const todos = '/todos';

  // App routes Map
  static Map<String, WidgetBuilder> routes = {
    welcome: (context) => const WelcomeScreen(),
    signin: (context) => const SignInPage(),
    signup: (context) => const SignUpPage(),
    todos: (context) => const TodoScreen(),
  };
}
