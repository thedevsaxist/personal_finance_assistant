import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'local_storage.g.dart';

@Riverpod(keepAlive: true)
FutureOr<LocalStorage> localStorage(Ref ref) async {
  final prefs = await SharedPreferences.getInstance();
  return LocalStorage(prefs);
}

/// LocalStorage
/// Contains utility functions for the app.
/// for initializing app local storage
/// for storing & getting data
/// for clearing all data in box
class LocalStorage {
  final SharedPreferences _prefs;
  LocalStorage(this._prefs);

  /// Add a single string item by key
  Future<void> setString(String key, String value) async {
    await _prefs.setString(key, value);
  }

  /// Get a single string item by key
  String? getString(String key) {
    return _prefs.getString(key);
  }

  /// Add a single Integer item by key
  Future<void> setInt(String key, int value) async {
    await _prefs.setInt(key, value);
  }

  /// Get a single Integer item by key
  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  /// Add a single bool item by key
  Future<void> setBool(String key, bool value) async {
    await _prefs.setBool(key, value);
  }

  /// Get a single bool item by key
  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  /// Clear all particular data in the local storage using the key
  Future<void> remove(String key) async {
    await _prefs.remove(key);
  }

  /// Clear all data in the local storage
  Future<void> clear() async {
    await _prefs.clear();
  }
}
