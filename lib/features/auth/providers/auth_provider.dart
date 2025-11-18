import 'package:flutter/foundation.dart';
import '../../../core/models/user_model.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _checkAuthStatus();
  }

  Future<void> _checkAuthStatus() async {
    final token = await _storageService.getToken();
    if (token != null) {
      _apiService.setToken(token);
      final userData = _storageService.getUser();
      if (userData != null) {
        _user = UserModel.fromJson(userData);
        notifyListeners();
      }
    }
  }

  Future<bool> register(String email, String password) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final user = await _apiService.register(email, password);
      _user = user;

      if (user.token != null) {
        await _storageService.saveToken(user.token!);
      }
      await _storageService.saveUser(user.toJson());

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final user = await _apiService.login(email, password);
      _user = user;

      if (user.token != null) {
        await _storageService.saveToken(user.token!);
      }
      await _storageService.saveUser(user.toJson());

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _user = null;
    await _storageService.clearAll();
    _apiService.setToken('');
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
