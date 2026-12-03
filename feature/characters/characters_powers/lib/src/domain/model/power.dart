import 'package:characters_powers/src/domain/model/power_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'power.freezed.dart';

/// A power as this page shows it.
@freezed
abstract class Power with _$Power {
  const factory Power({
    required PowerId id,
    required String name,
    required String category,
    required int rank,
    required bool rare,
  }) = _Power;
}
