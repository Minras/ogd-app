import 'package:flutter/foundation.dart';
import '../../../core/models/profile_model.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/storage_service.dart';

class ProfileProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  ProfileModel? _profile;
  bool _isLoading = false;
  String? _error;

  ProfileModel? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get hasProfile => _profile != null;

  ProfileProvider() {
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    final profileData = _storageService.getProfile();
    if (profileData != null) {
      _profile = ProfileModel.fromJson(profileData);
      notifyListeners();
    }
  }

  Future<bool> createProfile(Map<String, dynamic> profileData) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final profile = await _apiService.createProfile(profileData);
      _profile = profile;
      await _storageService.saveProfile(profile.toJson());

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

  Future<bool> updateProfile(Map<String, dynamic> profileData) async {
    if (_profile == null) return false;

    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final profile =
          await _apiService.updateProfile(_profile!.id, profileData);
      _profile = profile;
      await _storageService.saveProfile(profile.toJson());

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

  Future<String?> uploadPhoto(String filePath) async {
    try {
      final photoUrl = await _apiService.uploadPhoto(filePath);
      return photoUrl;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      return null;
    }
  }

  Future<bool> addPhoto(String photoUrl) async {
    if (_profile == null) return false;

    final updatedPhotos = [..._profile!.photos, photoUrl];
    return await updateProfile({'photos': updatedPhotos});
  }

  Future<bool> removePhoto(String photoUrl) async {
    if (_profile == null) return false;

    final updatedPhotos = _profile!.photos.where((p) => p != photoUrl).toList();
    return await updateProfile({'photos': updatedPhotos});
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
