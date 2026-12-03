// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'creator_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreatorDto {

 int get id; String get name; CreatorPortraitDto get portrait; String get role; int get firstCredit; int get works;
/// Create a copy of CreatorDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorDtoCopyWith<CreatorDto> get copyWith => _$CreatorDtoCopyWithImpl<CreatorDto>(this as CreatorDto, _$identity);

  /// Serializes this CreatorDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatorDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.portrait, _this.portrait) || other.portrait == _this.portrait)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.firstCredit, _this.firstCredit) || other.firstCredit == _this.firstCredit)&&(identical(other.works, _this.works) || other.works == _this.works));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatorDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.portrait,_this.role,_this.firstCredit,_this.works);
}

@override
String toString() {
  final _this = this as CreatorDto;
  return 'CreatorDto(id: ${_this.id}, name: ${_this.name}, portrait: ${_this.portrait}, role: ${_this.role}, firstCredit: ${_this.firstCredit}, works: ${_this.works})';
}


}

/// @nodoc
abstract mixin class $CreatorDtoCopyWith<$Res>  {
  factory $CreatorDtoCopyWith(CreatorDto value, $Res Function(CreatorDto) _then) = _$CreatorDtoCopyWithImpl;
@useResult
$Res call({
 int id, String name, CreatorPortraitDto portrait, String role, int firstCredit, int works
});


$CreatorPortraitDtoCopyWith<$Res> get portrait;

}
/// @nodoc
class _$CreatorDtoCopyWithImpl<$Res>
    implements $CreatorDtoCopyWith<$Res> {
  _$CreatorDtoCopyWithImpl(this._self, this._then);

  final CreatorDto _self;
  final $Res Function(CreatorDto) _then;

/// Create a copy of CreatorDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? portrait = null,Object? role = null,Object? firstCredit = null,Object? works = null,}) {
  return _then(CreatorDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,portrait: null == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as CreatorPortraitDto,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,firstCredit: null == firstCredit ? _self.firstCredit : firstCredit // ignore: cast_nullable_to_non_nullable
as int,works: null == works ? _self.works : works // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of CreatorDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreatorPortraitDtoCopyWith<$Res> get portrait {
  
  return $CreatorPortraitDtoCopyWith<$Res>(_self.portrait, (value) {
    return _then(_self.copyWith(portrait: value));
  });
}
}


/// Adds pattern-matching-related methods to [CreatorDto].
extension CreatorDtoPatterns on CreatorDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorDto value)  $default,){
final _that = this;
switch (_that) {
case _CreatorDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  CreatorPortraitDto portrait,  String role,  int firstCredit,  int works)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatorDto() when $default != null:
return $default(_that.id,_that.name,_that.portrait,_that.role,_that.firstCredit,_that.works);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  CreatorPortraitDto portrait,  String role,  int firstCredit,  int works)  $default,) {final _that = this;
switch (_that) {
case _CreatorDto():
return $default(_that.id,_that.name,_that.portrait,_that.role,_that.firstCredit,_that.works);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  CreatorPortraitDto portrait,  String role,  int firstCredit,  int works)?  $default,) {final _that = this;
switch (_that) {
case _CreatorDto() when $default != null:
return $default(_that.id,_that.name,_that.portrait,_that.role,_that.firstCredit,_that.works);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _CreatorDto implements CreatorDto {
  const _CreatorDto({required this.id, required this.name, required this.portrait, required this.role, required this.firstCredit, required this.works});
  factory _CreatorDto.fromJson(Map<String, dynamic> json) => _$CreatorDtoFromJson(json);

@override final  int id;
@override final  String name;
@override final  CreatorPortraitDto portrait;
@override final  String role;
@override final  int firstCredit;
@override final  int works;

/// Create a copy of CreatorDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorDtoCopyWith<_CreatorDto> get copyWith => __$CreatorDtoCopyWithImpl<_CreatorDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.portrait, portrait) || other.portrait == portrait)&&(identical(other.role, role) || other.role == role)&&(identical(other.firstCredit, firstCredit) || other.firstCredit == firstCredit)&&(identical(other.works, works) || other.works == works));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,portrait,role,firstCredit,works);
}

@override
String toString() {
    return 'CreatorDto(id: $id, name: $name, portrait: $portrait, role: $role, firstCredit: $firstCredit, works: $works)';
}


}

/// @nodoc
abstract mixin class _$CreatorDtoCopyWith<$Res> implements $CreatorDtoCopyWith<$Res> {
  factory _$CreatorDtoCopyWith(_CreatorDto value, $Res Function(_CreatorDto) _then) = __$CreatorDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, CreatorPortraitDto portrait, String role, int firstCredit, int works
});


@override $CreatorPortraitDtoCopyWith<$Res> get portrait;

}
/// @nodoc
class __$CreatorDtoCopyWithImpl<$Res>
    implements _$CreatorDtoCopyWith<$Res> {
  __$CreatorDtoCopyWithImpl(this._self, this._then);

  final _CreatorDto _self;
  final $Res Function(_CreatorDto) _then;

/// Create a copy of CreatorDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? portrait = null,Object? role = null,Object? firstCredit = null,Object? works = null,}) {
  return _then(_CreatorDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,portrait: null == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as CreatorPortraitDto,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,firstCredit: null == firstCredit ? _self.firstCredit : firstCredit // ignore: cast_nullable_to_non_nullable
as int,works: null == works ? _self.works : works // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of CreatorDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CreatorPortraitDtoCopyWith<$Res> get portrait {
  
  return $CreatorPortraitDtoCopyWith<$Res>(_self.portrait, (value) {
    return _then(_self.copyWith(portrait: value));
  });
}
}


/// @nodoc
mixin _$CreatorPortraitDto {

 String get path; String get variant;
/// Create a copy of CreatorPortraitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatorPortraitDtoCopyWith<CreatorPortraitDto> get copyWith => _$CreatorPortraitDtoCopyWithImpl<CreatorPortraitDto>(this as CreatorPortraitDto, _$identity);

  /// Serializes this CreatorPortraitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreatorPortraitDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatorPortraitDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreatorPortraitDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as CreatorPortraitDto;
  return 'CreatorPortraitDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $CreatorPortraitDtoCopyWith<$Res>  {
  factory $CreatorPortraitDtoCopyWith(CreatorPortraitDto value, $Res Function(CreatorPortraitDto) _then) = _$CreatorPortraitDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$CreatorPortraitDtoCopyWithImpl<$Res>
    implements $CreatorPortraitDtoCopyWith<$Res> {
  _$CreatorPortraitDtoCopyWithImpl(this._self, this._then);

  final CreatorPortraitDto _self;
  final $Res Function(CreatorPortraitDto) _then;

/// Create a copy of CreatorPortraitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(CreatorPortraitDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatorPortraitDto].
extension CreatorPortraitDtoPatterns on CreatorPortraitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatorPortraitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatorPortraitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatorPortraitDto value)  $default,){
final _that = this;
switch (_that) {
case _CreatorPortraitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatorPortraitDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreatorPortraitDto() when $default != null:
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
case _CreatorPortraitDto() when $default != null:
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
case _CreatorPortraitDto():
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
case _CreatorPortraitDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreatorPortraitDto implements CreatorPortraitDto {
  const _CreatorPortraitDto({required this.path, required this.variant});
  factory _CreatorPortraitDto.fromJson(Map<String, dynamic> json) => _$CreatorPortraitDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of CreatorPortraitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatorPortraitDtoCopyWith<_CreatorPortraitDto> get copyWith => __$CreatorPortraitDtoCopyWithImpl<_CreatorPortraitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreatorPortraitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatorPortraitDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'CreatorPortraitDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$CreatorPortraitDtoCopyWith<$Res> implements $CreatorPortraitDtoCopyWith<$Res> {
  factory _$CreatorPortraitDtoCopyWith(_CreatorPortraitDto value, $Res Function(_CreatorPortraitDto) _then) = __$CreatorPortraitDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$CreatorPortraitDtoCopyWithImpl<$Res>
    implements _$CreatorPortraitDtoCopyWith<$Res> {
  __$CreatorPortraitDtoCopyWithImpl(this._self, this._then);

  final _CreatorPortraitDto _self;
  final $Res Function(_CreatorPortraitDto) _then;

/// Create a copy of CreatorPortraitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_CreatorPortraitDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
