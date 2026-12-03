import 'package:creators_details/src/domain/model/creator_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'creator.freezed.dart';

/// A creator as this page shows it.
@freezed
abstract class Creator with _$Creator {
  const factory Creator({
    required CreatorId id,
    required String name,
    required String role,
    required int firstCredit,
    required int works,
  }) = _Creator;
}
