import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

abstract interface class NoticesLocalStorage {
  Future<Map<String, bool>> loadReadFlags();

  Future<void> saveReadFlags(Map<String, bool> flags);

  Future<void> clearReadFlags();
}

class SharedPrefsNoticesLocalStorage implements NoticesLocalStorage {
  SharedPrefsNoticesLocalStorage(this._prefs);

  static const _storageKey = 'notice_101_read_flags_v1';

  final SharedPreferences _prefs;

  @override
  Future<Map<String, bool>> loadReadFlags() async {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return {};
    try {
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return decoded.map((key, value) => MapEntry(key, value == true));
    } catch (_) {
      return {};
    }
  }

  @override
  Future<void> saveReadFlags(Map<String, bool> flags) async {
    await _prefs.setString(_storageKey, jsonEncode(flags));
  }

  @override
  Future<void> clearReadFlags() async {
    await _prefs.remove(_storageKey);
  }
}
