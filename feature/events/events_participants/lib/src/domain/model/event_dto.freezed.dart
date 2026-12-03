// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'event_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EventDto {

 int get id; String get name; int get year; int get issues; int get tieIns; bool get concluded;
/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$EventDtoCopyWith<EventDto> get copyWith => _$EventDtoCopyWithImpl<EventDto>(this as EventDto, _$identity);

  /// Serializes this EventDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as EventDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is EventDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.issues, _this.issues) || other.issues == _this.issues)&&(identical(other.tieIns, _this.tieIns) || other.tieIns == _this.tieIns)&&(identical(other.concluded, _this.concluded) || other.concluded == _this.concluded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as EventDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.year,_this.issues,_this.tieIns,_this.concluded);
}

@override
String toString() {
  final _this = this as EventDto;
  return 'EventDto(id: ${_this.id}, name: ${_this.name}, year: ${_this.year}, issues: ${_this.issues}, tieIns: ${_this.tieIns}, concluded: ${_this.concluded})';
}


}

/// @nodoc
abstract mixin class $EventDtoCopyWith<$Res>  {
  factory $EventDtoCopyWith(EventDto value, $Res Function(EventDto) _then) = _$EventDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, int year, int issues, int tieIns, bool concluded
});




}
/// @nodoc
class _$EventDtoCopyWithImpl<$Res>
    implements $EventDtoCopyWith<$Res> {
  _$EventDtoCopyWithImpl(this._self, this._then);

  final EventDto _self;
  final $Res Function(EventDto) _then;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? year = null,Object? issues = null,Object? tieIns = null,Object? concluded = null,}) {
  return _then(EventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as int,tieIns: null == tieIns ? _self.tieIns : tieIns // ignore: cast_nullable_to_non_nullable
as int,concluded: null == concluded ? _self.concluded : concluded // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [EventDto].
extension EventDtoPatterns on EventDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _EventDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _EventDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _EventDto value)  $default,){
final _that = this;
switch (_that) {
case _EventDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _EventDto value)?  $default,){
final _that = this;
switch (_that) {
case _EventDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int year,  int issues,  int tieIns,  bool concluded)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _EventDto() when $default != null:
return $default(_that.id,_that.name,_that.year,_that.issues,_that.tieIns,_that.concluded);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int year,  int issues,  int tieIns,  bool concluded)  $default,) {final _that = this;
switch (_that) {
case _EventDto():
return $default(_that.id,_that.name,_that.year,_that.issues,_that.tieIns,_that.concluded);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int year,  int issues,  int tieIns,  bool concluded)?  $default,) {final _that = this;
switch (_that) {
case _EventDto() when $default != null:
return $default(_that.id,_that.name,_that.year,_that.issues,_that.tieIns,_that.concluded);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _EventDto implements EventDto {
  const _EventDto({required this.id, required this.name, required this.year, required this.issues, required this.tieIns, required this.concluded});
  factory _EventDto.fromJson(Map<String, dynamic> json) => _$EventDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  int year;
@override final  int issues;
@override final  int tieIns;
@override final  bool concluded;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$EventDtoCopyWith<_EventDto> get copyWith => __$EventDtoCopyWithImpl<_EventDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$EventDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _EventDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.year, year) || other.year == year)&&(identical(other.issues, issues) || other.issues == issues)&&(identical(other.tieIns, tieIns) || other.tieIns == tieIns)&&(identical(other.concluded, concluded) || other.concluded == concluded));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,year,issues,tieIns,concluded);
}

@override
String toString() {
    return 'EventDto(id: $id, name: $name, year: $year, issues: $issues, tieIns: $tieIns, concluded: $concluded)';
}


}

/// @nodoc
abstract mixin class _$EventDtoCopyWith<$Res> implements $EventDtoCopyWith<$Res> {
  factory _$EventDtoCopyWith(_EventDto value, $Res Function(_EventDto) _then) = __$EventDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int year, int issues, int tieIns, bool concluded
});




}
/// @nodoc
class __$EventDtoCopyWithImpl<$Res>
    implements _$EventDtoCopyWith<$Res> {
  __$EventDtoCopyWithImpl(this._self, this._then);

  final _EventDto _self;
  final $Res Function(_EventDto) _then;

/// Create a copy of EventDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? year = null,Object? issues = null,Object? tieIns = null,Object? concluded = null,}) {
  return _then(_EventDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,issues: null == issues ? _self.issues : issues // ignore: cast_nullable_to_non_nullable
as int,tieIns: null == tieIns ? _self.tieIns : tieIns // ignore: cast_nullable_to_non_nullable
as int,concluded: null == concluded ? _self.concluded : concluded // ignore: cast_nullable_to_non_nullable
as bool,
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
