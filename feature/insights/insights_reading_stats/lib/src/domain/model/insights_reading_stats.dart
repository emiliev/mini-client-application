import 'package:insights_reading_stats/src/domain/model/download_id.dart';
import 'package:insights_reading_stats/src/domain/model/visit_id.dart';
import 'package:insights_reading_stats/src/domain/model/volume_id.dart';
import 'package:mc_media/mc_media.dart';

// What the sections show. Plain domain models: the wire shape is read
// here, by hand (`fromJson`), so the module needs no JSON codegen.

/// A visit as the recent section shows it.
final class Visit {
  const Visit({required this.id, required this.title, required this.picture});

  /// One record of `GET /v1/visits` (the backend's page envelope's
  /// `results`).
  factory Visit.fromJson(Map<String, dynamic> json) => Visit(
    id: VisitId(json['id'] as int),
    title: json['title'] as String,
    picture: ApiImage.fromJson(json['picture'] as Map<String, dynamic>),
  );

  final VisitId id;
  final String title;
  final ApiImage picture;
}

/// A download as the downloads section shows it.
final class Download {
  const Download({required this.id, required this.title, required this.cover});

  /// One record of `GET /v1/downloads` (the backend's page envelope's
  /// `results`).
  factory Download.fromJson(Map<String, dynamic> json) => Download(
    id: DownloadId(json['id'] as int),
    title: json['title'] as String,
    cover: ApiImage.fromJson(json['cover'] as Map<String, dynamic>),
  );

  final DownloadId id;
  final String title;
  final ApiImage cover;
}

/// A volume as the collection section shows it.
final class Volume {
  const Volume({required this.id, required this.title, required this.cover});

  /// One record of `GET /v1/volumes` (the backend's page envelope's
  /// `results`).
  factory Volume.fromJson(Map<String, dynamic> json) => Volume(
    id: VolumeId(json['id'] as int),
    title: json['title'] as String,
    cover: ApiImage.fromJson(json['cover'] as Map<String, dynamic>),
  );

  final VolumeId id;
  final String title;
  final ApiImage cover;
}
