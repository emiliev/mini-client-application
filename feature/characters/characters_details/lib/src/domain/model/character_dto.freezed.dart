// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CharacterDto {

 int get id; String get name; List<String> get aliases; String get description;/// An ISO 8601 instant. Kept as text, not shown.
 String get modified; ImageDto get thumbnail; List<String> get powers;/// Stat name to 1..100.
 Map<String, int> get stats; String get team; String get origin; int get firstAppearanceYear; AppearancesDto get appearances;
/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterDtoCopyWith<CharacterDto> get copyWith => _$CharacterDtoCopyWithImpl<CharacterDto>(this as CharacterDto, _$identity);

  /// Serializes this CharacterDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CharacterDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.aliases, _this.aliases)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.modified, _this.modified) || other.modified == _this.modified)&&(identical(other.thumbnail, _this.thumbnail) || other.thumbnail == _this.thumbnail)&&const DeepCollectionEquality().equals(other.powers, _this.powers)&&const DeepCollectionEquality().equals(other.stats, _this.stats)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.firstAppearanceYear, _this.firstAppearanceYear) || other.firstAppearanceYear == _this.firstAppearanceYear)&&(identical(other.appearances, _this.appearances) || other.appearances == _this.appearances));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CharacterDto;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.aliases),_this.description,_this.modified,_this.thumbnail,const DeepCollectionEquality().hash(_this.powers),const DeepCollectionEquality().hash(_this.stats),_this.team,_this.origin,_this.firstAppearanceYear,_this.appearances);
}

@override
String toString() {
  final _this = this as CharacterDto;
  return 'CharacterDto(id: ${_this.id}, name: ${_this.name}, aliases: ${_this.aliases}, description: ${_this.description}, modified: ${_this.modified}, thumbnail: ${_this.thumbnail}, powers: ${_this.powers}, stats: ${_this.stats}, team: ${_this.team}, origin: ${_this.origin}, firstAppearanceYear: ${_this.firstAppearanceYear}, appearances: ${_this.appearances})';
}


}

/// @nodoc
abstract mixin class $CharacterDtoCopyWith<$Res>  {
  factory $CharacterDtoCopyWith(CharacterDto value, $Res Function(CharacterDto) _then) = _$CharacterDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, List<String> aliases, String description, String modified, ImageDto thumbnail, List<String> powers, Map<String, int> stats, String team, String origin, int firstAppearanceYear, AppearancesDto appearances
});


$ImageDtoCopyWith<$Res> get thumbnail;$AppearancesDtoCopyWith<$Res> get appearances;

}
/// @nodoc
class _$CharacterDtoCopyWithImpl<$Res>
    implements $CharacterDtoCopyWith<$Res> {
  _$CharacterDtoCopyWithImpl(this._self, this._then);

  final CharacterDto _self;
  final $Res Function(CharacterDto) _then;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? description = null,Object? modified = null,Object? thumbnail = null,Object? powers = null,Object? stats = null,Object? team = null,Object? origin = null,Object? firstAppearanceYear = null,Object? appearances = null,}) {
  return _then(CharacterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as String,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ImageDto,powers: null == powers ? _self.powers : powers // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as Map<String, int>,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,firstAppearanceYear: null == firstAppearanceYear ? _self.firstAppearanceYear : firstAppearanceYear // ignore: cast_nullable_to_non_nullable
as int,appearances: null == appearances ? _self.appearances : appearances // ignore: cast_nullable_to_non_nullable
as AppearancesDto,
  ));
}
/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get thumbnail {
  
  return $ImageDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppearancesDtoCopyWith<$Res> get appearances {
  
  return $AppearancesDtoCopyWith<$Res>(_self.appearances, (value) {
    return _then(_self.copyWith(appearances: value));
  });
}
}


/// Adds pattern-matching-related methods to [CharacterDto].
extension CharacterDtoPatterns on CharacterDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterDto value)  $default,){
final _that = this;
switch (_that) {
case _CharacterDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterDto value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  List<String> aliases,  String description,  String modified,  ImageDto thumbnail,  List<String> powers,  Map<String, int> stats,  String team,  String origin,  int firstAppearanceYear,  AppearancesDto appearances)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.description,_that.modified,_that.thumbnail,_that.powers,_that.stats,_that.team,_that.origin,_that.firstAppearanceYear,_that.appearances);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  List<String> aliases,  String description,  String modified,  ImageDto thumbnail,  List<String> powers,  Map<String, int> stats,  String team,  String origin,  int firstAppearanceYear,  AppearancesDto appearances)  $default,) {final _that = this;
switch (_that) {
case _CharacterDto():
return $default(_that.id,_that.name,_that.aliases,_that.description,_that.modified,_that.thumbnail,_that.powers,_that.stats,_that.team,_that.origin,_that.firstAppearanceYear,_that.appearances);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  List<String> aliases,  String description,  String modified,  ImageDto thumbnail,  List<String> powers,  Map<String, int> stats,  String team,  String origin,  int firstAppearanceYear,  AppearancesDto appearances)?  $default,) {final _that = this;
switch (_that) {
case _CharacterDto() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.description,_that.modified,_that.thumbnail,_that.powers,_that.stats,_that.team,_that.origin,_that.firstAppearanceYear,_that.appearances);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CharacterDto implements CharacterDto {
  const _CharacterDto({required this.id, required this.name, required  List<String> aliases, required this.description, required this.modified, required this.thumbnail, required  List<String> powers, required  Map<String, int> stats, required this.team, required this.origin, required this.firstAppearanceYear, required this.appearances}): _aliases = aliases,_powers = powers,_stats = stats;
  factory _CharacterDto.fromJson(Map<String, dynamic> json) => _$CharacterDtoFromJson(json);

@override final  int id;
@override final  String name;
 final  List<String> _aliases;
@override List<String> get aliases {
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aliases);
}

@override final  String description;
/// An ISO 8601 instant. Kept as text, not shown.
@override final  String modified;
@override final  ImageDto thumbnail;
 final  List<String> _powers;
@override List<String> get powers {
  if (_powers is EqualUnmodifiableListView) return _powers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_powers);
}

/// Stat name to 1..100.
 final  Map<String, int> _stats;
/// Stat name to 1..100.
@override Map<String, int> get stats {
  if (_stats is EqualUnmodifiableMapView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_stats);
}

@override final  String team;
@override final  String origin;
@override final  int firstAppearanceYear;
@override final  AppearancesDto appearances;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterDtoCopyWith<_CharacterDto> get copyWith => __$CharacterDtoCopyWithImpl<_CharacterDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CharacterDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.aliases, _aliases)&&(identical(other.description, description) || other.description == description)&&(identical(other.modified, modified) || other.modified == modified)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail)&&const DeepCollectionEquality().equals(other.powers, _powers)&&const DeepCollectionEquality().equals(other.stats, _stats)&&(identical(other.team, team) || other.team == team)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.firstAppearanceYear, firstAppearanceYear) || other.firstAppearanceYear == firstAppearanceYear)&&(identical(other.appearances, appearances) || other.appearances == appearances));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_aliases),description,modified,thumbnail,const DeepCollectionEquality().hash(_powers),const DeepCollectionEquality().hash(_stats),team,origin,firstAppearanceYear,appearances);
}

@override
String toString() {
    return 'CharacterDto(id: $id, name: $name, aliases: $aliases, description: $description, modified: $modified, thumbnail: $thumbnail, powers: $powers, stats: $stats, team: $team, origin: $origin, firstAppearanceYear: $firstAppearanceYear, appearances: $appearances)';
}


}

/// @nodoc
abstract mixin class _$CharacterDtoCopyWith<$Res> implements $CharacterDtoCopyWith<$Res> {
  factory _$CharacterDtoCopyWith(_CharacterDto value, $Res Function(_CharacterDto) _then) = __$CharacterDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, List<String> aliases, String description, String modified, ImageDto thumbnail, List<String> powers, Map<String, int> stats, String team, String origin, int firstAppearanceYear, AppearancesDto appearances
});


@override $ImageDtoCopyWith<$Res> get thumbnail;@override $AppearancesDtoCopyWith<$Res> get appearances;

}
/// @nodoc
class __$CharacterDtoCopyWithImpl<$Res>
    implements _$CharacterDtoCopyWith<$Res> {
  __$CharacterDtoCopyWithImpl(this._self, this._then);

  final _CharacterDto _self;
  final $Res Function(_CharacterDto) _then;

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? description = null,Object? modified = null,Object? thumbnail = null,Object? powers = null,Object? stats = null,Object? team = null,Object? origin = null,Object? firstAppearanceYear = null,Object? appearances = null,}) {
  return _then(_CharacterDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,modified: null == modified ? _self.modified : modified // ignore: cast_nullable_to_non_nullable
as String,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ImageDto,powers: null == powers ? _self._powers : powers // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as Map<String, int>,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,firstAppearanceYear: null == firstAppearanceYear ? _self.firstAppearanceYear : firstAppearanceYear // ignore: cast_nullable_to_non_nullable
as int,appearances: null == appearances ? _self.appearances : appearances // ignore: cast_nullable_to_non_nullable
as AppearancesDto,
  ));
}

/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get thumbnail {
  
  return $ImageDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}/// Create a copy of CharacterDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AppearancesDtoCopyWith<$Res> get appearances {
  
  return $AppearancesDtoCopyWith<$Res>(_self.appearances, (value) {
    return _then(_self.copyWith(appearances: value));
  });
}
}


/// @nodoc
mixin _$ImageDto {

 String get path; String get variant;
/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<ImageDto> get copyWith => _$ImageDtoCopyWithImpl<ImageDto>(this as ImageDto, _$identity);

  /// Serializes this ImageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as ImageDto;
  return 'ImageDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $ImageDtoCopyWith<$Res>  {
  factory $ImageDtoCopyWith(ImageDto value, $Res Function(ImageDto) _then) = _$ImageDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$ImageDtoCopyWithImpl<$Res>
    implements $ImageDtoCopyWith<$Res> {
  _$ImageDtoCopyWithImpl(this._self, this._then);

  final ImageDto _self;
  final $Res Function(ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(ImageDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageDto].
extension ImageDtoPatterns on ImageDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageDto value)  $default,){
final _that = this;
switch (_that) {
case _ImageDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String variant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String variant)  $default,) {final _that = this;
switch (_that) {
case _ImageDto():
return $default(_that.path,_that.variant);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String variant)?  $default,) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageDto implements ImageDto {
  const _ImageDto({required this.path, required this.variant});
  factory _ImageDto.fromJson(Map<String, dynamic> json) => _$ImageDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageDtoCopyWith<_ImageDto> get copyWith => __$ImageDtoCopyWithImpl<_ImageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'ImageDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$ImageDtoCopyWith<$Res> implements $ImageDtoCopyWith<$Res> {
  factory _$ImageDtoCopyWith(_ImageDto value, $Res Function(_ImageDto) _then) = __$ImageDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$ImageDtoCopyWithImpl<$Res>
    implements _$ImageDtoCopyWith<$Res> {
  __$ImageDtoCopyWithImpl(this._self, this._then);

  final _ImageDto _self;
  final $Res Function(_ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_ImageDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$AppearancesDto {

 int get comics; int get series; int get events;
/// Create a copy of AppearancesDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AppearancesDtoCopyWith<AppearancesDto> get copyWith => _$AppearancesDtoCopyWithImpl<AppearancesDto>(this as AppearancesDto, _$identity);

  /// Serializes this AppearancesDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AppearancesDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AppearancesDto&&(identical(other.comics, _this.comics) || other.comics == _this.comics)&&(identical(other.series, _this.series) || other.series == _this.series)&&(identical(other.events, _this.events) || other.events == _this.events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AppearancesDto;
  return Object.hash(runtimeType,_this.comics,_this.series,_this.events);
}

@override
String toString() {
  final _this = this as AppearancesDto;
  return 'AppearancesDto(comics: ${_this.comics}, series: ${_this.series}, events: ${_this.events})';
}


}

/// @nodoc
abstract mixin class $AppearancesDtoCopyWith<$Res>  {
  factory $AppearancesDtoCopyWith(AppearancesDto value, $Res Function(AppearancesDto) _then) = _$AppearancesDtoCopyWithImpl;
@useResult
$Res call({
 int comics, int series, int events
});




}
/// @nodoc
class _$AppearancesDtoCopyWithImpl<$Res>
    implements $AppearancesDtoCopyWith<$Res> {
  _$AppearancesDtoCopyWithImpl(this._self, this._then);

  final AppearancesDto _self;
  final $Res Function(AppearancesDto) _then;

/// Create a copy of AppearancesDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? comics = null,Object? series = null,Object? events = null,}) {
  return _then(AppearancesDto(
comics: null == comics ? _self.comics : comics // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [AppearancesDto].
extension AppearancesDtoPatterns on AppearancesDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AppearancesDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AppearancesDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AppearancesDto value)  $default,){
final _that = this;
switch (_that) {
case _AppearancesDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AppearancesDto value)?  $default,){
final _that = this;
switch (_that) {
case _AppearancesDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int comics,  int series,  int events)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AppearancesDto() when $default != null:
return $default(_that.comics,_that.series,_that.events);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int comics,  int series,  int events)  $default,) {final _that = this;
switch (_that) {
case _AppearancesDto():
return $default(_that.comics,_that.series,_that.events);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int comics,  int series,  int events)?  $default,) {final _that = this;
switch (_that) {
case _AppearancesDto() when $default != null:
return $default(_that.comics,_that.series,_that.events);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AppearancesDto implements AppearancesDto {
  const _AppearancesDto({required this.comics, required this.series, required this.events});
  factory _AppearancesDto.fromJson(Map<String, dynamic> json) => _$AppearancesDtoFromJson(json);

@override final  int comics;
@override final  int series;
@override final  int events;

/// Create a copy of AppearancesDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AppearancesDtoCopyWith<_AppearancesDto> get copyWith => __$AppearancesDtoCopyWithImpl<_AppearancesDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AppearancesDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AppearancesDto&&(identical(other.comics, comics) || other.comics == comics)&&(identical(other.series, series) || other.series == series)&&(identical(other.events, events) || other.events == events));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,comics,series,events);
}

@override
String toString() {
    return 'AppearancesDto(comics: $comics, series: $series, events: $events)';
}


}

/// @nodoc
abstract mixin class _$AppearancesDtoCopyWith<$Res> implements $AppearancesDtoCopyWith<$Res> {
  factory _$AppearancesDtoCopyWith(_AppearancesDto value, $Res Function(_AppearancesDto) _then) = __$AppearancesDtoCopyWithImpl;
@override @useResult
$Res call({
 int comics, int series, int events
});




}
/// @nodoc
class __$AppearancesDtoCopyWithImpl<$Res>
    implements _$AppearancesDtoCopyWith<$Res> {
  __$AppearancesDtoCopyWithImpl(this._self, this._then);

  final _AppearancesDto _self;
  final $Res Function(_AppearancesDto) _then;

/// Create a copy of AppearancesDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? comics = null,Object? series = null,Object? events = null,}) {
  return _then(_AppearancesDto(
comics: null == comics ? _self.comics : comics // ignore: cast_nullable_to_non_nullable
as int,series: null == series ? _self.series : series // ignore: cast_nullable_to_non_nullable
as int,events: null == events ? _self.events : events // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ComicsPageDto {

 int get offset; int get limit; int get total; int get count; List<ComicSummaryDto> get results;
/// Create a copy of ComicsPageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicsPageDtoCopyWith<ComicsPageDto> get copyWith => _$ComicsPageDtoCopyWithImpl<ComicsPageDto>(this as ComicsPageDto, _$identity);

  /// Serializes this ComicsPageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComicsPageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicsPageDto&&(identical(other.offset, _this.offset) || other.offset == _this.offset)&&(identical(other.limit, _this.limit) || other.limit == _this.limit)&&(identical(other.total, _this.total) || other.total == _this.total)&&(identical(other.count, _this.count) || other.count == _this.count)&&const DeepCollectionEquality().equals(other.results, _this.results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComicsPageDto;
  return Object.hash(runtimeType,_this.offset,_this.limit,_this.total,_this.count,const DeepCollectionEquality().hash(_this.results));
}

@override
String toString() {
  final _this = this as ComicsPageDto;
  return 'ComicsPageDto(offset: ${_this.offset}, limit: ${_this.limit}, total: ${_this.total}, count: ${_this.count}, results: ${_this.results})';
}


}

/// @nodoc
abstract mixin class $ComicsPageDtoCopyWith<$Res>  {
  factory $ComicsPageDtoCopyWith(ComicsPageDto value, $Res Function(ComicsPageDto) _then) = _$ComicsPageDtoCopyWithImpl;
@useResult
$Res call({
 int offset, int limit, int total, int count, List<ComicSummaryDto> results
});




}
/// @nodoc
class _$ComicsPageDtoCopyWithImpl<$Res>
    implements $ComicsPageDtoCopyWith<$Res> {
  _$ComicsPageDtoCopyWithImpl(this._self, this._then);

  final ComicsPageDto _self;
  final $Res Function(ComicsPageDto) _then;

/// Create a copy of ComicsPageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? offset = null,Object? limit = null,Object? total = null,Object? count = null,Object? results = null,}) {
  return _then(ComicsPageDto(
offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self.results : results // ignore: cast_nullable_to_non_nullable
as List<ComicSummaryDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ComicsPageDto].
extension ComicsPageDtoPatterns on ComicsPageDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicsPageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicsPageDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicsPageDto value)  $default,){
final _that = this;
switch (_that) {
case _ComicsPageDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicsPageDto value)?  $default,){
final _that = this;
switch (_that) {
case _ComicsPageDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int offset,  int limit,  int total,  int count,  List<ComicSummaryDto> results)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicsPageDto() when $default != null:
return $default(_that.offset,_that.limit,_that.total,_that.count,_that.results);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int offset,  int limit,  int total,  int count,  List<ComicSummaryDto> results)  $default,) {final _that = this;
switch (_that) {
case _ComicsPageDto():
return $default(_that.offset,_that.limit,_that.total,_that.count,_that.results);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int offset,  int limit,  int total,  int count,  List<ComicSummaryDto> results)?  $default,) {final _that = this;
switch (_that) {
case _ComicsPageDto() when $default != null:
return $default(_that.offset,_that.limit,_that.total,_that.count,_that.results);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ComicsPageDto implements ComicsPageDto {
  const _ComicsPageDto({required this.offset, required this.limit, required this.total, required this.count, required  List<ComicSummaryDto> results}): _results = results;
  factory _ComicsPageDto.fromJson(Map<String, dynamic> json) => _$ComicsPageDtoFromJson(json);

@override final  int offset;
@override final  int limit;
@override final  int total;
@override final  int count;
 final  List<ComicSummaryDto> _results;
@override List<ComicSummaryDto> get results {
  if (_results is EqualUnmodifiableListView) return _results;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_results);
}


/// Create a copy of ComicsPageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicsPageDtoCopyWith<_ComicsPageDto> get copyWith => __$ComicsPageDtoCopyWithImpl<_ComicsPageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComicsPageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicsPageDto&&(identical(other.offset, offset) || other.offset == offset)&&(identical(other.limit, limit) || other.limit == limit)&&(identical(other.total, total) || other.total == total)&&(identical(other.count, count) || other.count == count)&&const DeepCollectionEquality().equals(other.results, _results));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,offset,limit,total,count,const DeepCollectionEquality().hash(_results));
}

@override
String toString() {
    return 'ComicsPageDto(offset: $offset, limit: $limit, total: $total, count: $count, results: $results)';
}


}

/// @nodoc
abstract mixin class _$ComicsPageDtoCopyWith<$Res> implements $ComicsPageDtoCopyWith<$Res> {
  factory _$ComicsPageDtoCopyWith(_ComicsPageDto value, $Res Function(_ComicsPageDto) _then) = __$ComicsPageDtoCopyWithImpl;
@override @useResult
$Res call({
 int offset, int limit, int total, int count, List<ComicSummaryDto> results
});




}
/// @nodoc
class __$ComicsPageDtoCopyWithImpl<$Res>
    implements _$ComicsPageDtoCopyWith<$Res> {
  __$ComicsPageDtoCopyWithImpl(this._self, this._then);

  final _ComicsPageDto _self;
  final $Res Function(_ComicsPageDto) _then;

/// Create a copy of ComicsPageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? offset = null,Object? limit = null,Object? total = null,Object? count = null,Object? results = null,}) {
  return _then(_ComicsPageDto(
offset: null == offset ? _self.offset : offset // ignore: cast_nullable_to_non_nullable
as int,limit: null == limit ? _self.limit : limit // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,results: null == results ? _self._results : results // ignore: cast_nullable_to_non_nullable
as List<ComicSummaryDto>,
  ));
}


}


/// @nodoc
mixin _$ComicSummaryDto {

 int get id; String get title; int get issueNumber; int get seriesId; String get releaseDate; ImageDto get cover;
/// Create a copy of ComicSummaryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicSummaryDtoCopyWith<ComicSummaryDto> get copyWith => _$ComicSummaryDtoCopyWithImpl<ComicSummaryDto>(this as ComicSummaryDto, _$identity);

  /// Serializes this ComicSummaryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComicSummaryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicSummaryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.issueNumber, _this.issueNumber) || other.issueNumber == _this.issueNumber)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComicSummaryDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.issueNumber,_this.seriesId,_this.releaseDate,_this.cover);
}

@override
String toString() {
  final _this = this as ComicSummaryDto;
  return 'ComicSummaryDto(id: ${_this.id}, title: ${_this.title}, issueNumber: ${_this.issueNumber}, seriesId: ${_this.seriesId}, releaseDate: ${_this.releaseDate}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $ComicSummaryDtoCopyWith<$Res>  {
  factory $ComicSummaryDtoCopyWith(ComicSummaryDto value, $Res Function(ComicSummaryDto) _then) = _$ComicSummaryDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ImageDto cover
});


$ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$ComicSummaryDtoCopyWithImpl<$Res>
    implements $ComicSummaryDtoCopyWith<$Res> {
  _$ComicSummaryDtoCopyWithImpl(this._self, this._then);

  final ComicSummaryDto _self;
  final $Res Function(ComicSummaryDto) _then;

/// Create a copy of ComicSummaryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,}) {
  return _then(ComicSummaryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}
/// Create a copy of ComicSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComicSummaryDto].
extension ComicSummaryDtoPatterns on ComicSummaryDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicSummaryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicSummaryDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicSummaryDto value)  $default,){
final _that = this;
switch (_that) {
case _ComicSummaryDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicSummaryDto value)?  $default,){
final _that = this;
switch (_that) {
case _ComicSummaryDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicSummaryDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover)  $default,) {final _that = this;
switch (_that) {
case _ComicSummaryDto():
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover)?  $default,) {final _that = this;
switch (_that) {
case _ComicSummaryDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ComicSummaryDto implements ComicSummaryDto {
  const _ComicSummaryDto({required this.id, required this.title, required this.issueNumber, required this.seriesId, required this.releaseDate, required this.cover});
  factory _ComicSummaryDto.fromJson(Map<String, dynamic> json) => _$ComicSummaryDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  int issueNumber;
@override final  int seriesId;
@override final  String releaseDate;
@override final  ImageDto cover;

/// Create a copy of ComicSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicSummaryDtoCopyWith<_ComicSummaryDto> get copyWith => __$ComicSummaryDtoCopyWithImpl<_ComicSummaryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComicSummaryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicSummaryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.issueNumber, issueNumber) || other.issueNumber == issueNumber)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.cover, cover) || other.cover == cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,issueNumber,seriesId,releaseDate,cover);
}

@override
String toString() {
    return 'ComicSummaryDto(id: $id, title: $title, issueNumber: $issueNumber, seriesId: $seriesId, releaseDate: $releaseDate, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$ComicSummaryDtoCopyWith<$Res> implements $ComicSummaryDtoCopyWith<$Res> {
  factory _$ComicSummaryDtoCopyWith(_ComicSummaryDto value, $Res Function(_ComicSummaryDto) _then) = __$ComicSummaryDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ImageDto cover
});


@override $ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$ComicSummaryDtoCopyWithImpl<$Res>
    implements _$ComicSummaryDtoCopyWith<$Res> {
  __$ComicSummaryDtoCopyWithImpl(this._self, this._then);

  final _ComicSummaryDto _self;
  final $Res Function(_ComicSummaryDto) _then;

/// Create a copy of ComicSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,}) {
  return _then(_ComicSummaryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}

/// Create a copy of ComicSummaryDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$FavouriteDto {

 String get kind; String get id; bool get favourite;
/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouriteDtoCopyWith<FavouriteDto> get copyWith => _$FavouriteDtoCopyWithImpl<FavouriteDto>(this as FavouriteDto, _$identity);

  /// Serializes this FavouriteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FavouriteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouriteDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.favourite, _this.favourite) || other.favourite == _this.favourite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FavouriteDto;
  return Object.hash(runtimeType,_this.kind,_this.id,_this.favourite);
}

@override
String toString() {
  final _this = this as FavouriteDto;
  return 'FavouriteDto(kind: ${_this.kind}, id: ${_this.id}, favourite: ${_this.favourite})';
}


}

/// @nodoc
abstract mixin class $FavouriteDtoCopyWith<$Res>  {
  factory $FavouriteDtoCopyWith(FavouriteDto value, $Res Function(FavouriteDto) _then) = _$FavouriteDtoCopyWithImpl;
@useResult
$Res call({
 String kind, String id, bool favourite
});




}
/// @nodoc
class _$FavouriteDtoCopyWithImpl<$Res>
    implements $FavouriteDtoCopyWith<$Res> {
  _$FavouriteDtoCopyWithImpl(this._self, this._then);

  final FavouriteDto _self;
  final $Res Function(FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,Object? favourite = null,}) {
  return _then(FavouriteDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FavouriteDto].
extension FavouriteDtoPatterns on FavouriteDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavouriteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavouriteDto value)  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavouriteDto value)?  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String id,  bool favourite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.kind,_that.id,_that.favourite);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String id,  bool favourite)  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto():
return $default(_that.kind,_that.id,_that.favourite);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String id,  bool favourite)?  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.kind,_that.id,_that.favourite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavouriteDto implements FavouriteDto {
  const _FavouriteDto({required this.kind, required this.id, required this.favourite});
  factory _FavouriteDto.fromJson(Map<String, dynamic> json) => _$FavouriteDtoFromJson(json);

@override final  String kind;
@override final  String id;
@override final  bool favourite;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouriteDtoCopyWith<_FavouriteDto> get copyWith => __$FavouriteDtoCopyWithImpl<_FavouriteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavouriteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouriteDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.favourite, favourite) || other.favourite == favourite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,id,favourite);
}

@override
String toString() {
    return 'FavouriteDto(kind: $kind, id: $id, favourite: $favourite)';
}


}

/// @nodoc
abstract mixin class _$FavouriteDtoCopyWith<$Res> implements $FavouriteDtoCopyWith<$Res> {
  factory _$FavouriteDtoCopyWith(_FavouriteDto value, $Res Function(_FavouriteDto) _then) = __$FavouriteDtoCopyWithImpl;
@override @useResult
$Res call({
 String kind, String id, bool favourite
});




}
/// @nodoc
class __$FavouriteDtoCopyWithImpl<$Res>
    implements _$FavouriteDtoCopyWith<$Res> {
  __$FavouriteDtoCopyWithImpl(this._self, this._then);

  final _FavouriteDto _self;
  final $Res Function(_FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? favourite = null,}) {
  return _then(_FavouriteDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
