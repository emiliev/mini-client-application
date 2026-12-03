import 'package:creators_details/src/domain/model/creator.dart';
import 'package:creators_details/src/domain/model/creator_dto.dart';
import 'package:creators_details/src/domain/model/creator_id.dart';

extension CreatorDtoMapper on CreatorDto {
  Creator toDomain() => Creator(
    id: CreatorId(id),
    name: name,
    role: role,
    firstCredit: firstCredit,
    works: works,
  );
}
