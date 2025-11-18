import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/user_model.dart';
import '../models/profile_model.dart';
import '../models/match_model.dart';
import '../models/message_model.dart';
import '../models/filters_model.dart';

class ApiService {
  // Update this with your backend URL
  static const String baseUrl = 'http://localhost:8000/api';

  String? _token;

  void setToken(String token) {
    _token = token;
  }

  String? getToken() {
    return _token;
  }

  Map<String, String> get _headers {
    final headers = {
      'Content-Type': 'application/json',
    };
    if (_token != null) {
      headers['Authorization'] = 'Bearer $_token';
    }
    return headers;
  }

  // Auth endpoints
  Future<UserModel> register(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/register'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = json.decode(response.body);
      final user = UserModel.fromJson(data);
      if (user.token != null) {
        setToken(user.token!);
      }
      return user;
    } else {
      throw Exception('Failed to register: ${response.body}');
    }
  }

  Future<UserModel> login(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/auth/login'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'email': email,
        'password': password,
      }),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final user = UserModel.fromJson(data);
      if (user.token != null) {
        setToken(user.token!);
      }
      return user;
    } else {
      throw Exception('Failed to login: ${response.body}');
    }
  }

  // Profile endpoints
  Future<ProfileModel> createProfile(Map<String, dynamic> profileData) async {
    final response = await http.post(
      Uri.parse('$baseUrl/profiles'),
      headers: _headers,
      body: json.encode(profileData),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return ProfileModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create profile: ${response.body}');
    }
  }

  Future<ProfileModel> updateProfile(
      String profileId, Map<String, dynamic> profileData) async {
    final response = await http.put(
      Uri.parse('$baseUrl/profiles/$profileId'),
      headers: _headers,
      body: json.encode(profileData),
    );

    if (response.statusCode == 200) {
      return ProfileModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update profile: ${response.body}');
    }
  }

  Future<ProfileModel> getProfile(String userId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/profiles/$userId'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      return ProfileModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to get profile: ${response.body}');
    }
  }

  Future<String> uploadPhoto(String filePath) async {
    // This is a placeholder - implement multipart file upload
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/photos/upload'),
    );

    request.headers.addAll(_headers);
    request.files.add(await http.MultipartFile.fromPath('photo', filePath));

    final response = await request.send();
    final responseData = await response.stream.bytesToString();

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = json.decode(responseData);
      return data['url'] ?? '';
    } else {
      throw Exception('Failed to upload photo: $responseData');
    }
  }

  // Matching endpoints
  Future<List<ProfileModel>> getDiscoverProfiles(FiltersModel filters) async {
    final queryParams = filters.toJson();
    final uri = Uri.parse('$baseUrl/matching/discover')
        .replace(queryParameters: queryParams.map((k, v) => MapEntry(k, v.toString())));

    final response = await http.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => ProfileModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get discover profiles: ${response.body}');
    }
  }

  Future<void> swipeProfile(String profileId, bool isLike) async {
    final response = await http.post(
      Uri.parse('$baseUrl/matching/swipe'),
      headers: _headers,
      body: json.encode({
        'profile_id': profileId,
        'is_like': isLike,
      }),
    );

    if (response.statusCode != 200 && response.statusCode != 201) {
      throw Exception('Failed to swipe profile: ${response.body}');
    }
  }

  Future<List<MatchModel>> getMatches() async {
    final response = await http.get(
      Uri.parse('$baseUrl/matching/matches'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => MatchModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get matches: ${response.body}');
    }
  }

  // Chat endpoints
  Future<List<MessageModel>> getMessages(String matchId) async {
    final response = await http.get(
      Uri.parse('$baseUrl/chat/$matchId/messages'),
      headers: _headers,
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => MessageModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get messages: ${response.body}');
    }
  }

  Future<MessageModel> sendMessage(String matchId, String content) async {
    final response = await http.post(
      Uri.parse('$baseUrl/chat/$matchId/messages'),
      headers: _headers,
      body: json.encode({
        'content': content,
      }),
    );

    if (response.statusCode == 200 || response.statusCode == 201) {
      return MessageModel.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to send message: ${response.body}');
    }
  }
}
