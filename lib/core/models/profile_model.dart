import 'package:equatable/equatable.dart';

class ProfileModel extends Equatable {
  final String id;
  final String userId;
  final String name;
  final int age;
  final String gender;
  final String bio;
  final List<String> photos;
  final List<String> interests;
  final String location;
  final int? distance;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  const ProfileModel({
    required this.id,
    required this.userId,
    required this.name,
    required this.age,
    required this.gender,
    this.bio = '',
    this.photos = const [],
    this.interests = const [],
    this.location = '',
    this.distance,
    this.createdAt,
    this.updatedAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'] ?? json['_id'] ?? '',
      userId: json['user_id'] ?? json['userId'] ?? '',
      name: json['name'] ?? '',
      age: json['age'] ?? 18,
      gender: json['gender'] ?? '',
      bio: json['bio'] ?? '',
      photos: List<String>.from(json['photos'] ?? []),
      interests: List<String>.from(json['interests'] ?? []),
      location: json['location'] ?? '',
      distance: json['distance'],
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'name': name,
      'age': age,
      'gender': gender,
      'bio': bio,
      'photos': photos,
      'interests': interests,
      'location': location,
      'distance': distance,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  ProfileModel copyWith({
    String? id,
    String? userId,
    String? name,
    int? age,
    String? gender,
    String? bio,
    List<String>? photos,
    List<String>? interests,
    String? location,
    int? distance,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return ProfileModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      bio: bio ?? this.bio,
      photos: photos ?? this.photos,
      interests: interests ?? this.interests,
      location: location ?? this.location,
      distance: distance ?? this.distance,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        userId,
        name,
        age,
        gender,
        bio,
        photos,
        interests,
        location,
        distance,
        createdAt,
        updatedAt,
      ];
}
