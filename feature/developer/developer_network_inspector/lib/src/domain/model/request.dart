// Scaffolded by mcgen from mcgen.yaml; edit the spec or a keep region.

import 'package:developer_network_inspector/src/domain/model/request_id.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:mc_media/mc_media.dart';

part 'request.freezed.dart';

@freezed
abstract class Request with _$Request {
  const factory Request({
    required RequestId id,
    required String name,
    required ApiImage icon,
  }) = _Request;
}
