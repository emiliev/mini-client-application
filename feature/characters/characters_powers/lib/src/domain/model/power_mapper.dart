import 'package:characters_powers/src/domain/model/power.dart';
import 'package:characters_powers/src/domain/model/power_dto.dart';
import 'package:characters_powers/src/domain/model/power_id.dart';

extension PowerDtoMapper on PowerDto {
  Power toDomain() => Power(
    id: PowerId(id),
    name: name,
    category: category,
    rank: rank,
    rare: rare,
  );
}
