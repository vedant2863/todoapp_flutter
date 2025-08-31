import 'package:shared_preferences/shared_preferences.dart';

// Theme preferences
class ThemePrefs {
  static const _key = 'theme_mode'; // system | light | dark

  // Save the theme mode
  Future<void> save(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, value);
  }

  // Read the theme mode
  Future<String?> read() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }
}
