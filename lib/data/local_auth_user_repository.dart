import 'package:shared_preferences/shared_preferences.dart';
import 'package:task_10_local_json/domain/auth_user.dart';

class LocalAuthUserRepository {
  final String _storageKey = 'auth_user';
  final SharedPreferencesAsync _prefs;

  // singleton pattern
  LocalAuthUserRepository._(this._prefs);
  static final LocalAuthUserRepository instance = LocalAuthUserRepository._(
    SharedPreferencesAsync(),
  );
  factory LocalAuthUserRepository({SharedPreferencesAsync? prefs}) {
    if (prefs != null) {
      return LocalAuthUserRepository._(prefs);
    }
    return instance;
  }

  Future<void> saveUserSession(AuthUser user) async {
    await _prefs.setString(_storageKey, user.toJson());
  }

  Future<AuthUser?> loadUserSession() async {
    final jsonString = await _prefs.getString(_storageKey);
    if (jsonString != null) {
      return AuthUser.fromJson(jsonString);
    }
    return null;
  }

  Future<void> clearUserSession() async {
    await _prefs.remove(_storageKey);
  }
}
