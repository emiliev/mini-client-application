// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'run_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RunDto {

 int get id; String get title; RunCoverDto get cover; String get status; int get issueCount; int get startYear;
/// Create a copy of RunDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RunDtoCopyWith<RunDto> get copyWith => _$RunDtoCopyWithImpl<RunDto>(this as RunDto, _$identity);

  /// Serializes this RunDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RunDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RunDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.issueCount, _this.issueCount) || other.issueCount == _this.issueCount)&&(identical(other.startYear, _this.startYear) || other.startYear == _this.startYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RunDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover,_this.status,_this.issueCount,_this.startYear);
}

@override
String toString() {
  final _this = this as RunDto;
  return 'RunDto(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover}, status: ${_this.status}, issueCount: ${_this.issueCount}, startYear: ${_this.startYear})';
}


}

/// @nodoc
abstract mixin class $RunDtoCopyWith<$Res>  {
  factory $RunDtoCopyWith(RunDto value, $Res Function(RunDto) _then) = _$RunDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, RunCoverDto cover, String status, int issueCount, int startYear
});


$RunCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$RunDtoCopyWithImpl<$Res>
    implements $RunDtoCopyWith<$Res> {
  _$RunDtoCopyWithImpl(this._self, this._then);

  final RunDto _self;
  final $Res Function(RunDto) _then;

/// Create a copy of RunDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? status = null,Object? issueCount = null,Object? startYear = null,}) {
  return _then(RunDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as RunCoverDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,issueCount: null == issueCount ? _self.issueCount : issueCount // ignore: cast_nullable_to_non_nullable
as int,startYear: null == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of RunDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RunCoverDtoCopyWith<$Res> get cover {
  
  return $RunCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [RunDto].
extension RunDtoPatterns on RunDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RunDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RunDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RunDto value)  $default,){
final _that = this;
switch (_that) {
case _RunDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RunDto value)?  $default,){
final _that = this;
switch (_that) {
case _RunDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  RunCoverDto cover,  String status,  int issueCount,  int startYear)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RunDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.status,_that.issueCount,_that.startYear);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  RunCoverDto cover,  String status,  int issueCount,  int startYear)  $default,) {final _that = this;
switch (_that) {
case _RunDto():
return $default(_that.id,_that.title,_that.cover,_that.status,_that.issueCount,_that.startYear);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  RunCoverDto cover,  String status,  int issueCount,  int startYear)?  $default,) {final _that = this;
switch (_that) {
case _RunDto() when $default != null:
return $default(_that.id,_that.title,_that.cover,_that.status,_that.issueCount,_that.startYear);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _RunDto implements RunDto {
  const _RunDto({required this.id, required this.title, required this.cover, required this.status, required this.issueCount, required this.startYear});
  factory _RunDto.fromJson(Map<String, dynamic> json) => _$RunDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  RunCoverDto cover;
@override final  String status;
@override final  int issueCount;
@override final  int startYear;

/// Create a copy of RunDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RunDtoCopyWith<_RunDto> get copyWith => __$RunDtoCopyWithImpl<_RunDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RunDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RunDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.status, status) || other.status == status)&&(identical(other.issueCount, issueCount) || other.issueCount == issueCount)&&(identical(other.startYear, startYear) || other.startYear == startYear));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover,status,issueCount,startYear);
}

@override
String toString() {
    return 'RunDto(id: $id, title: $title, cover: $cover, status: $status, issueCount: $issueCount, startYear: $startYear)';
}


}

/// @nodoc
abstract mixin class _$RunDtoCopyWith<$Res> implements $RunDtoCopyWith<$Res> {
  factory _$RunDtoCopyWith(_RunDto value, $Res Function(_RunDto) _then) = __$RunDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, RunCoverDto cover, String status, int issueCount, int startYear
});


@override $RunCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$RunDtoCopyWithImpl<$Res>
    implements _$RunDtoCopyWith<$Res> {
  __$RunDtoCopyWithImpl(this._self, this._then);

  final _RunDto _self;
  final $Res Function(_RunDto) _then;

/// Create a copy of RunDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,Object? status = null,Object? issueCount = null,Object? startYear = null,}) {
  return _then(_RunDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as RunCoverDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,issueCount: null == issueCount ? _self.issueCount : issueCount // ignore: cast_nullable_to_non_nullable
as int,startYear: null == startYear ? _self.startYear : startYear // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of RunDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RunCoverDtoCopyWith<$Res> get cover {
  
  return $RunCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$RunCoverDto {

 String get path; String get variant;
/// Create a copy of RunCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RunCoverDtoCopyWith<RunCoverDto> get copyWith => _$RunCoverDtoCopyWithImpl<RunCoverDto>(this as RunCoverDto, _$identity);

  /// Serializes this RunCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RunCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RunCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RunCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as RunCoverDto;
  return 'RunCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $RunCoverDtoCopyWith<$Res>  {
  factory $RunCoverDtoCopyWith(RunCoverDto value, $Res Function(RunCoverDto) _then) = _$RunCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$RunCoverDtoCopyWithImpl<$Res>
    implements $RunCoverDtoCopyWith<$Res> {
  _$RunCoverDtoCopyWithImpl(this._self, this._then);

  final RunCoverDto _self;
  final $Res Function(RunCoverDto) _then;

/// Create a copy of RunCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(RunCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [RunCoverDto].
extension RunCoverDtoPatterns on RunCoverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RunCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RunCoverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RunCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _RunCoverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RunCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _RunCoverDto() when $default != null:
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
case _RunCoverDto() when $default != null:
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
case _RunCoverDto():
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
case _RunCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RunCoverDto implements RunCoverDto {
  const _RunCoverDto({required this.path, required this.variant});
  factory _RunCoverDto.fromJson(Map<String, dynamic> json) => _$RunCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of RunCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RunCoverDtoCopyWith<_RunCoverDto> get copyWith => __$RunCoverDtoCopyWithImpl<_RunCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RunCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RunCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'RunCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$RunCoverDtoCopyWith<$Res> implements $RunCoverDtoCopyWith<$Res> {
  factory _$RunCoverDtoCopyWith(_RunCoverDto value, $Res Function(_RunCoverDto) _then) = __$RunCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$RunCoverDtoCopyWithImpl<$Res>
    implements _$RunCoverDtoCopyWith<$Res> {
  __$RunCoverDtoCopyWithImpl(this._self, this._then);

  final _RunCoverDto _self;
  final $Res Function(_RunCoverDto) _then;

/// Create a copy of RunCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_RunCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
