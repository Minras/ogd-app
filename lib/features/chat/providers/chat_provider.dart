import 'package:flutter/foundation.dart';
import '../../../core/models/message_model.dart';
import '../../../core/services/api_service.dart';

class ChatProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  Map<String, List<MessageModel>> _conversations = {};
  bool _isLoading = false;
  String? _error;

  Map<String, List<MessageModel>> get conversations => _conversations;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<MessageModel> getMessages(String matchId) {
    return _conversations[matchId] ?? [];
  }

  Future<void> loadMessages(String matchId) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      final messages = await _apiService.getMessages(matchId);
      _conversations[matchId] = messages;

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> sendMessage(String matchId, String content) async {
    try {
      final message = await _apiService.sendMessage(matchId, content);

      // Add the new message to the conversation
      if (_conversations[matchId] == null) {
        _conversations[matchId] = [];
      }
      _conversations[matchId]!.add(message);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  void addMessage(MessageModel message) {
    if (_conversations[message.matchId] == null) {
      _conversations[message.matchId] = [];
    }
    _conversations[message.matchId]!.add(message);
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
