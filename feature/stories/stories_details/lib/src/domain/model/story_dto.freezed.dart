// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'story_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$StoryDto {

 int get id; String get title; int get parts; int get startIssue; String get tone;
/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoryDtoCopyWith<StoryDto> get copyWith => _$StoryDtoCopyWithImpl<StoryDto>(this as StoryDto, _$identity);

  /// Serializes this StoryDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as StoryDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoryDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.parts, _this.parts) || other.parts == _this.parts)&&(identical(other.startIssue, _this.startIssue) || other.startIssue == _this.startIssue)&&(identical(other.tone, _this.tone) || other.tone == _this.tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as StoryDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.parts,_this.startIssue,_this.tone);
}

@override
String toString() {
  final _this = this as StoryDto;
  return 'StoryDto(id: ${_this.id}, title: ${_this.title}, parts: ${_this.parts}, startIssue: ${_this.startIssue}, tone: ${_this.tone})';
}


}

/// @nodoc
abstract mixin class $StoryDtoCopyWith<$Res>  {
  factory $StoryDtoCopyWith(StoryDto value, $Res Function(StoryDto) _then) = _$StoryDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, int parts, int startIssue, String tone
});




}
/// @nodoc
class _$StoryDtoCopyWithImpl<$Res>
    implements $StoryDtoCopyWith<$Res> {
  _$StoryDtoCopyWithImpl(this._self, this._then);

  final StoryDto _self;
  final $Res Function(StoryDto) _then;

/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? parts = null,Object? startIssue = null,Object? tone = null,}) {
  return _then(StoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as int,startIssue: null == startIssue ? _self.startIssue : startIssue // ignore: cast_nullable_to_non_nullable
as int,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [StoryDto].
extension StoryDtoPatterns on StoryDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoryDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoryDto value)  $default,){
final _that = this;
switch (_that) {
case _StoryDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoryDto value)?  $default,){
final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  int parts,  int startIssue,  String tone)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
return $default(_that.id,_that.title,_that.parts,_that.startIssue,_that.tone);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  int parts,  int startIssue,  String tone)  $default,) {final _that = this;
switch (_that) {
case _StoryDto():
return $default(_that.id,_that.title,_that.parts,_that.startIssue,_that.tone);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  int parts,  int startIssue,  String tone)?  $default,) {final _that = this;
switch (_that) {
case _StoryDto() when $default != null:
return $default(_that.id,_that.title,_that.parts,_that.startIssue,_that.tone);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _StoryDto implements StoryDto {
  const _StoryDto({required this.id, required this.title, required this.parts, required this.startIssue, required this.tone});
  factory _StoryDto.fromJson(Map<String, dynamic> json) => _$StoryDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  int parts;
@override final  int startIssue;
@override final  String tone;

/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoryDtoCopyWith<_StoryDto> get copyWith => __$StoryDtoCopyWithImpl<_StoryDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$StoryDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoryDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.parts, parts) || other.parts == parts)&&(identical(other.startIssue, startIssue) || other.startIssue == startIssue)&&(identical(other.tone, tone) || other.tone == tone));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,parts,startIssue,tone);
}

@override
String toString() {
    return 'StoryDto(id: $id, title: $title, parts: $parts, startIssue: $startIssue, tone: $tone)';
}


}

/// @nodoc
abstract mixin class _$StoryDtoCopyWith<$Res> implements $StoryDtoCopyWith<$Res> {
  factory _$StoryDtoCopyWith(_StoryDto value, $Res Function(_StoryDto) _then) = __$StoryDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, int parts, int startIssue, String tone
});




}
/// @nodoc
class __$StoryDtoCopyWithImpl<$Res>
    implements _$StoryDtoCopyWith<$Res> {
  __$StoryDtoCopyWithImpl(this._self, this._then);

  final _StoryDto _self;
  final $Res Function(_StoryDto) _then;

/// Create a copy of StoryDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? parts = null,Object? startIssue = null,Object? tone = null,}) {
  return _then(_StoryDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,parts: null == parts ? _self.parts : parts // ignore: cast_nullable_to_non_nullable
as int,startIssue: null == startIssue ? _self.startIssue : startIssue // ignore: cast_nullable_to_non_nullable
as int,tone: null == tone ? _self.tone : tone // ignore: cast_nullable_to_non_nullable
as String,
  ));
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
