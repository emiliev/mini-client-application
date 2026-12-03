// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'team_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TeamDto {

 int get id; String get name; TeamEmblemDto get emblem; String get base; int get founded; int get memberCount; bool get active;
/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamDtoCopyWith<TeamDto> get copyWith => _$TeamDtoCopyWithImpl<TeamDto>(this as TeamDto, _$identity);

  /// Serializes this TeamDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeamDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.emblem, _this.emblem) || other.emblem == _this.emblem)&&(identical(other.base, _this.base) || other.base == _this.base)&&(identical(other.founded, _this.founded) || other.founded == _this.founded)&&(identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount)&&(identical(other.active, _this.active) || other.active == _this.active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeamDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.emblem,_this.base,_this.founded,_this.memberCount,_this.active);
}

@override
String toString() {
  final _this = this as TeamDto;
  return 'TeamDto(id: ${_this.id}, name: ${_this.name}, emblem: ${_this.emblem}, base: ${_this.base}, founded: ${_this.founded}, memberCount: ${_this.memberCount}, active: ${_this.active})';
}


}

/// @nodoc
abstract mixin class $TeamDtoCopyWith<$Res>  {
  factory $TeamDtoCopyWith(TeamDto value, $Res Function(TeamDto) _then) = _$TeamDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, TeamEmblemDto emblem, String base, int founded, int memberCount, bool active
});


$TeamEmblemDtoCopyWith<$Res> get emblem;

}
/// @nodoc
class _$TeamDtoCopyWithImpl<$Res>
    implements $TeamDtoCopyWith<$Res> {
  _$TeamDtoCopyWithImpl(this._self, this._then);

  final TeamDto _self;
  final $Res Function(TeamDto) _then;

/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? emblem = null,Object? base = null,Object? founded = null,Object? memberCount = null,Object? active = null,}) {
  return _then(TeamDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emblem: null == emblem ? _self.emblem : emblem // ignore: cast_nullable_to_non_nullable
as TeamEmblemDto,base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as String,founded: null == founded ? _self.founded : founded // ignore: cast_nullable_to_non_nullable
as int,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}
/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamEmblemDtoCopyWith<$Res> get emblem {
  
  return $TeamEmblemDtoCopyWith<$Res>(_self.emblem, (value) {
    return _then(_self.copyWith(emblem: value));
  });
}
}


/// Adds pattern-matching-related methods to [TeamDto].
extension TeamDtoPatterns on TeamDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamDto value)  $default,){
final _that = this;
switch (_that) {
case _TeamDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  TeamEmblemDto emblem,  String base,  int founded,  int memberCount,  bool active)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
return $default(_that.id,_that.name,_that.emblem,_that.base,_that.founded,_that.memberCount,_that.active);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  TeamEmblemDto emblem,  String base,  int founded,  int memberCount,  bool active)  $default,) {final _that = this;
switch (_that) {
case _TeamDto():
return $default(_that.id,_that.name,_that.emblem,_that.base,_that.founded,_that.memberCount,_that.active);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  TeamEmblemDto emblem,  String base,  int founded,  int memberCount,  bool active)?  $default,) {final _that = this;
switch (_that) {
case _TeamDto() when $default != null:
return $default(_that.id,_that.name,_that.emblem,_that.base,_that.founded,_that.memberCount,_that.active);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _TeamDto implements TeamDto {
  const _TeamDto({required this.id, required this.name, required this.emblem, required this.base, required this.founded, required this.memberCount, required this.active});
  factory _TeamDto.fromJson(Map<String, dynamic> json) => _$TeamDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  TeamEmblemDto emblem;
@override final  String base;
@override final  int founded;
@override final  int memberCount;
@override final  bool active;

/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamDtoCopyWith<_TeamDto> get copyWith => __$TeamDtoCopyWithImpl<_TeamDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.emblem, emblem) || other.emblem == emblem)&&(identical(other.base, base) || other.base == base)&&(identical(other.founded, founded) || other.founded == founded)&&(identical(other.memberCount, memberCount) || other.memberCount == memberCount)&&(identical(other.active, active) || other.active == active));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,emblem,base,founded,memberCount,active);
}

@override
String toString() {
    return 'TeamDto(id: $id, name: $name, emblem: $emblem, base: $base, founded: $founded, memberCount: $memberCount, active: $active)';
}


}

/// @nodoc
abstract mixin class _$TeamDtoCopyWith<$Res> implements $TeamDtoCopyWith<$Res> {
  factory _$TeamDtoCopyWith(_TeamDto value, $Res Function(_TeamDto) _then) = __$TeamDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, TeamEmblemDto emblem, String base, int founded, int memberCount, bool active
});


@override $TeamEmblemDtoCopyWith<$Res> get emblem;

}
/// @nodoc
class __$TeamDtoCopyWithImpl<$Res>
    implements _$TeamDtoCopyWith<$Res> {
  __$TeamDtoCopyWithImpl(this._self, this._then);

  final _TeamDto _self;
  final $Res Function(_TeamDto) _then;

/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? emblem = null,Object? base = null,Object? founded = null,Object? memberCount = null,Object? active = null,}) {
  return _then(_TeamDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,emblem: null == emblem ? _self.emblem : emblem // ignore: cast_nullable_to_non_nullable
as TeamEmblemDto,base: null == base ? _self.base : base // ignore: cast_nullable_to_non_nullable
as String,founded: null == founded ? _self.founded : founded // ignore: cast_nullable_to_non_nullable
as int,memberCount: null == memberCount ? _self.memberCount : memberCount // ignore: cast_nullable_to_non_nullable
as int,active: null == active ? _self.active : active // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

/// Create a copy of TeamDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$TeamEmblemDtoCopyWith<$Res> get emblem {
  
  return $TeamEmblemDtoCopyWith<$Res>(_self.emblem, (value) {
    return _then(_self.copyWith(emblem: value));
  });
}
}


/// @nodoc
mixin _$TeamEmblemDto {

 String get path; String get variant;
/// Create a copy of TeamEmblemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TeamEmblemDtoCopyWith<TeamEmblemDto> get copyWith => _$TeamEmblemDtoCopyWithImpl<TeamEmblemDto>(this as TeamEmblemDto, _$identity);

  /// Serializes this TeamEmblemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TeamEmblemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TeamEmblemDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TeamEmblemDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as TeamEmblemDto;
  return 'TeamEmblemDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $TeamEmblemDtoCopyWith<$Res>  {
  factory $TeamEmblemDtoCopyWith(TeamEmblemDto value, $Res Function(TeamEmblemDto) _then) = _$TeamEmblemDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$TeamEmblemDtoCopyWithImpl<$Res>
    implements $TeamEmblemDtoCopyWith<$Res> {
  _$TeamEmblemDtoCopyWithImpl(this._self, this._then);

  final TeamEmblemDto _self;
  final $Res Function(TeamEmblemDto) _then;

/// Create a copy of TeamEmblemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(TeamEmblemDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [TeamEmblemDto].
extension TeamEmblemDtoPatterns on TeamEmblemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TeamEmblemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TeamEmblemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TeamEmblemDto value)  $default,){
final _that = this;
switch (_that) {
case _TeamEmblemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TeamEmblemDto value)?  $default,){
final _that = this;
switch (_that) {
case _TeamEmblemDto() when $default != null:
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
case _TeamEmblemDto() when $default != null:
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
case _TeamEmblemDto():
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
case _TeamEmblemDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TeamEmblemDto implements TeamEmblemDto {
  const _TeamEmblemDto({required this.path, required this.variant});
  factory _TeamEmblemDto.fromJson(Map<String, dynamic> json) => _$TeamEmblemDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of TeamEmblemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TeamEmblemDtoCopyWith<_TeamEmblemDto> get copyWith => __$TeamEmblemDtoCopyWithImpl<_TeamEmblemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TeamEmblemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TeamEmblemDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'TeamEmblemDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$TeamEmblemDtoCopyWith<$Res> implements $TeamEmblemDtoCopyWith<$Res> {
  factory _$TeamEmblemDtoCopyWith(_TeamEmblemDto value, $Res Function(_TeamEmblemDto) _then) = __$TeamEmblemDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$TeamEmblemDtoCopyWithImpl<$Res>
    implements _$TeamEmblemDtoCopyWith<$Res> {
  __$TeamEmblemDtoCopyWithImpl(this._self, this._then);

  final _TeamEmblemDto _self;
  final $Res Function(_TeamEmblemDto) _then;

/// Create a copy of TeamEmblemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_TeamEmblemDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
