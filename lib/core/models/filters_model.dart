import 'package:equatable/equatable.dart';

class FiltersModel extends Equatable {
  final int minAge;
  final int maxAge;
  final List<String> genders;
  final int maxDistance;
  final List<String> interests;

  const FiltersModel({
    this.minAge = 18,
    this.maxAge = 100,
    this.genders = const ['Male', 'Female', 'Other'],
    this.maxDistance = 50,
    this.interests = const [],
  });

  factory FiltersModel.fromJson(Map<String, dynamic> json) {
    return FiltersModel(
      minAge: json['min_age'] ?? 18,
      maxAge: json['max_age'] ?? 100,
      genders: List<String>.from(json['genders'] ?? ['Male', 'Female', 'Other']),
      maxDistance: json['max_distance'] ?? 50,
      interests: List<String>.from(json['interests'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'min_age': minAge,
      'max_age': maxAge,
      'genders': genders,
      'max_distance': maxDistance,
      'interests': interests,
    };
  }

  FiltersModel copyWith({
    int? minAge,
    int? maxAge,
    List<String>? genders,
    int? maxDistance,
    List<String>? interests,
  }) {
    return FiltersModel(
      minAge: minAge ?? this.minAge,
      maxAge: maxAge ?? this.maxAge,
      genders: genders ?? this.genders,
      maxDistance: maxDistance ?? this.maxDistance,
      interests: interests ?? this.interests,
    );
  }

  @override
  List<Object?> get props => [minAge, maxAge, genders, maxDistance, interests];
}
