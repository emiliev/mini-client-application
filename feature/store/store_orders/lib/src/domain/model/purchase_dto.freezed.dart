// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'purchase_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PurchaseDto {

 int get id; String get reference; PurchaseCoverDto get cover; String get status; int get items; int get total;
/// Create a copy of PurchaseDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseDtoCopyWith<PurchaseDto> get copyWith => _$PurchaseDtoCopyWithImpl<PurchaseDto>(this as PurchaseDto, _$identity);

  /// Serializes this PurchaseDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PurchaseDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.reference, _this.reference) || other.reference == _this.reference)&&(identical(other.cover, _this.cover) || other.cover == _this.cover)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.items, _this.items) || other.items == _this.items)&&(identical(other.total, _this.total) || other.total == _this.total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PurchaseDto;
  return Object.hash(runtimeType,_this.id,_this.reference,_this.cover,_this.status,_this.items,_this.total);
}

@override
String toString() {
  final _this = this as PurchaseDto;
  return 'PurchaseDto(id: ${_this.id}, reference: ${_this.reference}, cover: ${_this.cover}, status: ${_this.status}, items: ${_this.items}, total: ${_this.total})';
}


}

/// @nodoc
abstract mixin class $PurchaseDtoCopyWith<$Res>  {
  factory $PurchaseDtoCopyWith(PurchaseDto value, $Res Function(PurchaseDto) _then) = _$PurchaseDtoCopyWithImpl;
@useResult
$Res call({
 int id, String reference, PurchaseCoverDto cover, String status, int items, int total
});


$PurchaseCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$PurchaseDtoCopyWithImpl<$Res>
    implements $PurchaseDtoCopyWith<$Res> {
  _$PurchaseDtoCopyWithImpl(this._self, this._then);

  final PurchaseDto _self;
  final $Res Function(PurchaseDto) _then;

/// Create a copy of PurchaseDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? reference = null,Object? cover = null,Object? status = null,Object? items = null,Object? total = null,}) {
  return _then(PurchaseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as PurchaseCoverDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}
/// Create a copy of PurchaseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseCoverDtoCopyWith<$Res> get cover {
  
  return $PurchaseCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [PurchaseDto].
extension PurchaseDtoPatterns on PurchaseDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseDto value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseDto value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String reference,  PurchaseCoverDto cover,  String status,  int items,  int total)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PurchaseDto() when $default != null:
return $default(_that.id,_that.reference,_that.cover,_that.status,_that.items,_that.total);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String reference,  PurchaseCoverDto cover,  String status,  int items,  int total)  $default,) {final _that = this;
switch (_that) {
case _PurchaseDto():
return $default(_that.id,_that.reference,_that.cover,_that.status,_that.items,_that.total);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String reference,  PurchaseCoverDto cover,  String status,  int items,  int total)?  $default,) {final _that = this;
switch (_that) {
case _PurchaseDto() when $default != null:
return $default(_that.id,_that.reference,_that.cover,_that.status,_that.items,_that.total);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _PurchaseDto implements PurchaseDto {
  const _PurchaseDto({required this.id, required this.reference, required this.cover, required this.status, required this.items, required this.total});
  factory _PurchaseDto.fromJson(Map<String, dynamic> json) => _$PurchaseDtoFromJson(json);

@override final  int id;
@override final  String reference;
@override final  PurchaseCoverDto cover;
@override final  String status;
@override final  int items;
@override final  int total;

/// Create a copy of PurchaseDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseDtoCopyWith<_PurchaseDto> get copyWith => __$PurchaseDtoCopyWithImpl<_PurchaseDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseDto&&(identical(other.id, id) || other.id == id)&&(identical(other.reference, reference) || other.reference == reference)&&(identical(other.cover, cover) || other.cover == cover)&&(identical(other.status, status) || other.status == status)&&(identical(other.items, items) || other.items == items)&&(identical(other.total, total) || other.total == total));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,reference,cover,status,items,total);
}

@override
String toString() {
    return 'PurchaseDto(id: $id, reference: $reference, cover: $cover, status: $status, items: $items, total: $total)';
}


}

/// @nodoc
abstract mixin class _$PurchaseDtoCopyWith<$Res> implements $PurchaseDtoCopyWith<$Res> {
  factory _$PurchaseDtoCopyWith(_PurchaseDto value, $Res Function(_PurchaseDto) _then) = __$PurchaseDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String reference, PurchaseCoverDto cover, String status, int items, int total
});


@override $PurchaseCoverDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$PurchaseDtoCopyWithImpl<$Res>
    implements _$PurchaseDtoCopyWith<$Res> {
  __$PurchaseDtoCopyWithImpl(this._self, this._then);

  final _PurchaseDto _self;
  final $Res Function(_PurchaseDto) _then;

/// Create a copy of PurchaseDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? reference = null,Object? cover = null,Object? status = null,Object? items = null,Object? total = null,}) {
  return _then(_PurchaseDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,reference: null == reference ? _self.reference : reference // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as PurchaseCoverDto,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as int,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

/// Create a copy of PurchaseDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PurchaseCoverDtoCopyWith<$Res> get cover {
  
  return $PurchaseCoverDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// @nodoc
mixin _$PurchaseCoverDto {

 String get path; String get variant;
/// Create a copy of PurchaseCoverDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PurchaseCoverDtoCopyWith<PurchaseCoverDto> get copyWith => _$PurchaseCoverDtoCopyWithImpl<PurchaseCoverDto>(this as PurchaseCoverDto, _$identity);

  /// Serializes this PurchaseCoverDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PurchaseCoverDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PurchaseCoverDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PurchaseCoverDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as PurchaseCoverDto;
  return 'PurchaseCoverDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $PurchaseCoverDtoCopyWith<$Res>  {
  factory $PurchaseCoverDtoCopyWith(PurchaseCoverDto value, $Res Function(PurchaseCoverDto) _then) = _$PurchaseCoverDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$PurchaseCoverDtoCopyWithImpl<$Res>
    implements $PurchaseCoverDtoCopyWith<$Res> {
  _$PurchaseCoverDtoCopyWithImpl(this._self, this._then);

  final PurchaseCoverDto _self;
  final $Res Function(PurchaseCoverDto) _then;

/// Create a copy of PurchaseCoverDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(PurchaseCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PurchaseCoverDto].
extension PurchaseCoverDtoPatterns on PurchaseCoverDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PurchaseCoverDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PurchaseCoverDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PurchaseCoverDto value)  $default,){
final _that = this;
switch (_that) {
case _PurchaseCoverDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PurchaseCoverDto value)?  $default,){
final _that = this;
switch (_that) {
case _PurchaseCoverDto() when $default != null:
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
case _PurchaseCoverDto() when $default != null:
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
case _PurchaseCoverDto():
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
case _PurchaseCoverDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PurchaseCoverDto implements PurchaseCoverDto {
  const _PurchaseCoverDto({required this.path, required this.variant});
  factory _PurchaseCoverDto.fromJson(Map<String, dynamic> json) => _$PurchaseCoverDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of PurchaseCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PurchaseCoverDtoCopyWith<_PurchaseCoverDto> get copyWith => __$PurchaseCoverDtoCopyWithImpl<_PurchaseCoverDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PurchaseCoverDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PurchaseCoverDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'PurchaseCoverDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$PurchaseCoverDtoCopyWith<$Res> implements $PurchaseCoverDtoCopyWith<$Res> {
  factory _$PurchaseCoverDtoCopyWith(_PurchaseCoverDto value, $Res Function(_PurchaseCoverDto) _then) = __$PurchaseCoverDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$PurchaseCoverDtoCopyWithImpl<$Res>
    implements _$PurchaseCoverDtoCopyWith<$Res> {
  __$PurchaseCoverDtoCopyWithImpl(this._self, this._then);

  final _PurchaseCoverDto _self;
  final $Res Function(_PurchaseCoverDto) _then;

/// Create a copy of PurchaseCoverDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_PurchaseCoverDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
