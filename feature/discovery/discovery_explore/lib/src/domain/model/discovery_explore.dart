import 'package:discovery_explore/src/domain/model/creator_id.dart';
import 'package:discovery_explore/src/domain/model/location_id.dart';
import 'package:discovery_explore/src/domain/model/team_id.dart';
import 'package:mc_media/mc_media.dart';

// What the sections show. Plain domain models: the wire shape is read
// here, by hand (`fromJson`), so the module needs no JSON codegen.

/// A team as the teams section shows it.
final class Team {
  const Team({required this.id, required this.name, required this.emblem});

  /// One record of `GET /v1/teams` (the backend's page envelope's
  /// `results`).
  factory Team.fromJson(Map<String, dynamic> json) => Team(
    id: TeamId(json['id'] as int),
    name: json['name'] as String,
    emblem: ApiImage.fromJson(json['emblem'] as Map<String, dynamic>),
  );

  final TeamId id;
  final String name;
  final ApiImage emblem;
}

/// A location as the locations section shows it.
final class Location {
  const Location({required this.id, required this.name, required this.picture});

  /// One record of `GET /v1/locations` (the backend's page envelope's
  /// `results`).
  factory Location.fromJson(Map<String, dynamic> json) => Location(
    id: LocationId(json['id'] as int),
    name: json['name'] as String,
    picture: ApiImage.fromJson(json['picture'] as Map<String, dynamic>),
  );

  final LocationId id;
  final String name;
  final ApiImage picture;
}

/// A creator as the creators section shows it.
final class Creator {
  const Creator({required this.id, required this.name, required this.portrait});

  /// One record of `GET /v1/creators` (the backend's page envelope's
  /// `results`).
  factory Creator.fromJson(Map<String, dynamic> json) => Creator(
    id: CreatorId(json['id'] as int),
    name: json['name'] as String,
    portrait: ApiImage.fromJson(json['portrait'] as Map<String, dynamic>),
  );

  final CreatorId id;
  final String name;
  final ApiImage portrait;
}
