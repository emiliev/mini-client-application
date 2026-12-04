// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';
import 'package:notifications_inbox/src/domain/model/alert_id.dart';

part 'alert.freezed.dart';

@freezed
abstract class Alert with _$Alert {
  const factory Alert({
    required AlertId id,
    required String headline,
    required ApiImage icon,
  }) = _Alert;
}
