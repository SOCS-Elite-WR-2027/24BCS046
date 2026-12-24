import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_error.dart';

/// Abstraction over key-value local persistence (Android & Web compatible).
abstract interface class LocalStorageService {
  Future<void> setBool(String key, bool value);
  Future<bool> getBool(String key, {bool defaultValue = false});
  Future<void> setStringList(String key, List<String> value);
  Future<List<String>> getStringList(String key);
  Future<void> setJsonList(String key, List<Map<String, dynamic>> items);
  Future<List<Map<String, dynamic>>> getJsonList(String key);
  Future<void> setJsonMap(String key, Map<String, dynamic>? value);
  Future<Map<String, dynamic>?> getJsonMap(String key);
  Future<void> remove(String key);
}

/// SharedPreferences-backed implementation of [LocalStorageService].
class PrefsLocalStorageService implements LocalStorageService {
  PrefsLocalStorageService([this._prefs]);

  SharedPreferences? _prefs;

  Future<SharedPreferences> get _instance async {
    _prefs ??= await SharedPreferences.getInstance();
    return _prefs!;
  }

  @override
  Future<bool> getBool(String key, {bool defaultValue = false}) async {
    try {
      final prefs = await _instance;
      return prefs.getBool(key) ?? defaultValue;
    } catch (e) {
      throw AppError(
        message: 'Failed to read local flag for "$key".',
        code: 'storage_read_error',
        cause: e,
      );
    }
  }

  @override
  Future<void> setBool(String key, bool value) async {
    try {
      final prefs = await _instance;
      await prefs.setBool(key, value);
    } catch (e) {
      throw AppError(
        message: 'Failed to save local flag for "$key".',
        code: 'storage_write_error',
        cause: e,
      );
    }
  }

  @override
  Future<List<String>> getStringList(String key) async {
    try {
      final prefs = await _instance;
      return prefs.getStringList(key) ?? <String>[];
    } catch (e) {
      throw AppError(
        message: 'Failed to read local list for "$key".',
        code: 'storage_read_error',
        cause: e,
      );
    }
  }

  @override
  Future<void> setStringList(String key, List<String> value) async {
    try {
      final prefs = await _instance;
      await prefs.setStringList(key, value);
    } catch (e) {
      throw AppError(
        message: 'Failed to save local list for "$key".',
        code: 'storage_write_error',
        cause: e,
      );
    }
  }

  @override
  Future<List<Map<String, dynamic>>> getJsonList(String key) async {
    try {
      final prefs = await _instance;
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) return <Map<String, dynamic>>[];
      final decoded = jsonDecode(raw) as List<dynamic>;
      return decoded
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList();
    } catch (e) {
      throw AppError(
        message: 'Failed to decode local JSON list for "$key".',
        code: 'storage_decode_error',
        cause: e,
      );
    }
  }

  @override
  Future<void> setJsonList(String key, List<Map<String, dynamic>> items) async {
    try {
      final prefs = await _instance;
      await prefs.setString(key, jsonEncode(items));
    } catch (e) {
      throw AppError(
        message: 'Failed to encode local JSON list for "$key".',
        code: 'storage_encode_error',
        cause: e,
      );
    }
  }

  @override
  Future<Map<String, dynamic>?> getJsonMap(String key) async {
    try {
      final prefs = await _instance;
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) return null;
      final decoded = jsonDecode(raw);
      if (decoded is Map) return Map<String, dynamic>.from(decoded);
      return null;
    } catch (e) {
      throw AppError(
        message: 'Failed to decode local JSON object for "$key".',
        code: 'storage_decode_error',
        cause: e,
      );
    }
  }

  @override
  Future<void> setJsonMap(String key, Map<String, dynamic>? value) async {
    try {
      final prefs = await _instance;
      if (value == null) {
        await prefs.remove(key);
      } else {
        await prefs.setString(key, jsonEncode(value));
      }
    } catch (e) {
      throw AppError(
        message: 'Failed to encode local JSON object for "$key".',
        code: 'storage_encode_error',
        cause: e,
      );
    }
  }

  @override
  Future<void> remove(String key) async {
    final prefs = await _instance;
    await prefs.remove(key);
  }
}
