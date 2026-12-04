import 'package:discovery_home/src/domain/model/article_id.dart';
import 'package:discovery_home/src/domain/model/event_id.dart';
import 'package:discovery_home/src/domain/model/issue_id.dart';
import 'package:mc_media/mc_media.dart';

// What the sections show. Plain domain models: the wire shape is read
// here, by hand (`fromJson`), so the module needs no JSON codegen.

/// A event as the events section shows it.
final class Event {
  const Event({required this.id, required this.name, required this.banner});

  /// One record of `GET /v1/events` (the backend's page envelope's
  /// `results`).
  factory Event.fromJson(Map<String, dynamic> json) => Event(
    id: EventId(json['id'] as int),
    name: json['name'] as String,
    banner: ApiImage.fromJson(json['banner'] as Map<String, dynamic>),
  );

  final EventId id;
  final String name;
  final ApiImage banner;
}

/// A issue as the issues section shows it.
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

/// A article as the news section shows it.
final class Article {
  const Article({
    required this.id,
    required this.headline,
    required this.picture,
  });

  /// One record of `GET /v1/articles` (the backend's page envelope's
  /// `results`).
  factory Article.fromJson(Map<String, dynamic> json) => Article(
    id: ArticleId(json['id'] as int),
    headline: json['headline'] as String,
    picture: ApiImage.fromJson(json['picture'] as Map<String, dynamic>),
  );

  final ArticleId id;
  final String headline;
  final ApiImage picture;
}
