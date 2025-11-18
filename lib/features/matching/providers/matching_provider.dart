import 'package:flutter/foundation.dart';
import '../../../core/models/profile_model.dart';
import '../../../core/models/match_model.dart';
import '../../../core/models/filters_model.dart';
import '../../../core/services/api_service.dart';
import '../../../core/services/storage_service.dart';

class MatchingProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();

  List<ProfileModel> _discoverProfiles = [];
  List<MatchModel> _matches = [];
  FiltersModel _filters = const FiltersModel();
  bool _isLoading = false;
  String? _error;

  List<ProfileModel> get discoverProfiles => _discoverProfiles;
  List<MatchModel> get matches => _matches;
  FiltersModel get filters => _filters;
  bool get isLoading => _isLoading;
  String? get error => _error;

  MatchingProvider() {
    _loadFilters();
  }

  Future<void> _loadFilters() async {
    final filtersData = _storageService.getFilters();
    if (filtersData != null) {
      _filters = FiltersModel.fromJson(filtersData);
      notifyListeners();
    }
  }

  Future<void> updateFilters(FiltersModel newFilters) async {
    _filters = newFilters;
    await _storageService.saveFilters(newFilters.toJson());
    notifyListeners();
    await loadDiscoverProfiles();
  }

  Future<void> loadDiscoverProfiles() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final profiles = await _apiService.getDiscoverProfiles(_filters);
      _discoverProfiles = profiles;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> swipeProfile(ProfileModel profile, bool isLike) async {
    try {
      await _apiService.swipeProfile(profile.id, isLike);

      // Remove the swiped profile from the list
      _discoverProfiles.removeWhere((p) => p.id == profile.id);
      notifyListeners();

      // If it was a like, check for matches
      if (isLike) {
        await loadMatches();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> loadMatches() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final matches = await _apiService.getMatches();
      _matches = matches;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
