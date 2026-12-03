import 'package:mc_media/mc_media.dart';
import 'package:series_progress/src/domain/model/creator_id.dart';
import 'package:series_progress/src/domain/model/issue_id.dart';
import 'package:series_progress/src/domain/model/run_id.dart';

// What the sections show. Plain domain models: the wire shape is read
// here, by hand (`fromJson`), so the module needs no JSON codegen.

/// A issue as the continueReading section shows it.
final class Issue {
  const Issue({required this.id, required this.title, required this.cover});

  /// One record of `GET /v1/issues` (the backend's page envelope's
  /// `results`).
  factory Issue.fromJson(Map<String, dynamic> json) => Issue(
    id: IssueId(json['id'] as int),
    title: json['title'] as String,
    cover: ApiImage.fromJson(json['cover'] as Map<String, dynamic>),
  );

  final IssueId id;
  final String title;
  final ApiImage cover;
}

/// A run as the following section shows it.
final class Run {
  const Run({required this.id, required this.title, required this.cover});

  /// One record of `GET /v1/runs` (the backend's page envelope's
  /// `results`).
  factory Run.fromJson(Map<String, dynamic> json) => Run(
    id: RunId(json['id'] as int),
    title: json['title'] as String,
    cover: ApiImage.fromJson(json['cover'] as Map<String, dynamic>),
  );

  final RunId id;
  final String title;
  final ApiImage cover;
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
