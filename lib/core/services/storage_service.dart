import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'dart:convert';

class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();
  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // Secure storage for sensitive data
  Future<void> saveToken(String token) async {
    await _secureStorage.write(key: 'auth_token', value: token);
  }

  Future<String?> getToken() async {
    return await _secureStorage.read(key: 'auth_token');
  }

  Future<void> deleteToken() async {
    await _secureStorage.delete(key: 'auth_token');
  }

  // Regular storage for non-sensitive data
  Future<void> saveUser(Map<String, dynamic> user) async {
    await _prefs?.setString('user', json.encode(user));
  }

  Map<String, dynamic>? getUser() {
    final userStr = _prefs?.getString('user');
    if (userStr != null) {
      return json.decode(userStr);
    }
    return null;
  }

  Future<void> saveProfile(Map<String, dynamic> profile) async {
    await _prefs?.setString('profile', json.encode(profile));
  }

  Map<String, dynamic>? getProfile() {
    final profileStr = _prefs?.getString('profile');
    if (profileStr != null) {
      return json.decode(profileStr);
    }
    return null;
  }

  Future<void> saveFilters(Map<String, dynamic> filters) async {
    await _prefs?.setString('filters', json.encode(filters));
  }

  Map<String, dynamic>? getFilters() {
    final filtersStr = _prefs?.getString('filters');
    if (filtersStr != null) {
      return json.decode(filtersStr);
    }
    return null;
  }

  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    await _prefs?.clear();
  }

  Future<void> saveBool(String key, bool value) async {
    await _prefs?.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs?.getBool(key);
  }
}
