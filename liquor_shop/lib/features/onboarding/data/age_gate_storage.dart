import 'package:shared_preferences/shared_preferences.dart';

/// Remembers that the user confirmed they are of legal drinking age,
/// so the age check only shows on the first launch.
class AgeGateStorage {
  const AgeGateStorage._();

  static const _key = 'age_verified';

  /// Legal drinking age in Nepal.
  static const int minimumAge = 18;

  static Future<bool> isVerified() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }

  static Future<void> setVerified() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, true);
  }
}
