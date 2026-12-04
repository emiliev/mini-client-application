import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notifications_details/src/domain/model/alert_id.dart';

part 'alert.freezed.dart';

/// A alert as this page shows it.
@freezed
abstract class Alert with _$Alert {
  const factory Alert({
    required AlertId id,
    required String headline,
    required String topic,
    required int ageHours,
    required bool read,
  }) = _Alert;
}
