import 'package:library_collection_stats/src/domain/model/favourite_id.dart';
import 'package:library_collection_stats/src/domain/model/shelf_id.dart';
import 'package:library_collection_stats/src/domain/model/volume_id.dart';
import 'package:mc_media/mc_media.dart';

// What the sections show. Plain domain models: the wire shape is read
// here, by hand (`fromJson`), so the module needs no JSON codegen.

/// A volume as the owned section shows it.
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

/// A shelf as the shelves section shows it.
final class Shelf {
  const Shelf({required this.id, required this.name, required this.cover});

  /// One record of `GET /v1/shelves` (the backend's page envelope's
  /// `results`).
  factory Shelf.fromJson(Map<String, dynamic> json) => Shelf(
    id: ShelfId(json['id'] as int),
    name: json['name'] as String,
    cover: ApiImage.fromJson(json['cover'] as Map<String, dynamic>),
  );

  final ShelfId id;
  final String name;
  final ApiImage cover;
}

/// A favourite as the favourites section shows it.
final class Favourite {
  const Favourite({required this.id, required this.title, required this.cover});

  /// One record of `GET /v1/favourites` (the backend's page envelope's
  /// `results`).
  factory Favourite.fromJson(Map<String, dynamic> json) => Favourite(
    id: FavouriteId(json['id'] as int),
    title: json['title'] as String,
    cover: ApiImage.fromJson(json['cover'] as Map<String, dynamic>),
  );

  final FavouriteId id;
  final String title;
  final ApiImage cover;
}
