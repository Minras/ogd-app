import 'package:equatable/equatable.dart';
import 'profile_model.dart';

class MatchModel extends Equatable {
  final String id;
  final String userId;
  final String matchedUserId;
  final ProfileModel? matchedProfile;
  final DateTime matchedAt;
  final String? lastMessage;
  final DateTime? lastMessageAt;

  const MatchModel({
    required this.id,
    required this.userId,
    required this.matchedUserId,
    this.matchedProfile,
    required this.matchedAt,
    this.lastMessage,
    this.lastMessageAt,
  });

  factory MatchModel.fromJson(Map<String, dynamic> json) {
    return MatchModel(
      id: json['id'] ?? json['_id'] ?? '',
      userId: json['user_id'] ?? json['userId'] ?? '',
      matchedUserId: json['matched_user_id'] ?? json['matchedUserId'] ?? '',
      matchedProfile: json['matched_profile'] != null
          ? ProfileModel.fromJson(json['matched_profile'])
          : null,
      matchedAt: json['matched_at'] != null
          ? DateTime.parse(json['matched_at'])
          : DateTime.now(),
      lastMessage: json['last_message'],
      lastMessageAt: json['last_message_at'] != null
          ? DateTime.parse(json['last_message_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'matched_user_id': matchedUserId,
      'matched_profile': matchedProfile?.toJson(),
      'matched_at': matchedAt.toIso8601String(),
      'last_message': lastMessage,
      'last_message_at': lastMessageAt?.toIso8601String(),
    };
  }

  MatchModel copyWith({
    String? id,
    String? userId,
    String? matchedUserId,
    ProfileModel? matchedProfile,
    DateTime? matchedAt,
    String? lastMessage,
    DateTime? lastMessageAt,
  }) {
    return MatchModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      matchedUserId: matchedUserId ?? this.matchedUserId,
      matchedProfile: matchedProfile ?? this.matchedProfile,
      matchedAt: matchedAt ?? this.matchedAt,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        matchedUserId,
        matchedProfile,
        matchedAt,
        lastMessage,
        lastMessageAt,
      ];
}
