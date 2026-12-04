// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'leader.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Leader {

 LeaderId get id; String get handle; ApiImage get avatar;
/// Create a copy of Leader
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LeaderCopyWith<Leader> get copyWith => _$LeaderCopyWithImpl<Leader>(this as Leader, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Leader;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Leader&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.handle, _this.handle) || other.handle == _this.handle)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar));
}


@override
int get hashCode {
  final _this = this as Leader;
  return Object.hash(runtimeType,_this.id,_this.handle,_this.avatar);
}

@override
String toString() {
  final _this = this as Leader;
  return 'Leader(id: ${_this.id}, handle: ${_this.handle}, avatar: ${_this.avatar})';
}


}

/// @nodoc
abstract mixin class $LeaderCopyWith<$Res>  {
  factory $LeaderCopyWith(Leader value, $Res Function(Leader) _then) = _$LeaderCopyWithImpl;
@useResult
$Res call({
 LeaderId id, String handle, ApiImage avatar
});




}
/// @nodoc
class _$LeaderCopyWithImpl<$Res>
    implements $LeaderCopyWith<$Res> {
  _$LeaderCopyWithImpl(this._self, this._then);

  final Leader _self;
  final $Res Function(Leader) _then;

/// Create a copy of Leader
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? handle = null,Object? avatar = null,}) {
  return _then(Leader(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LeaderId,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [Leader].
extension LeaderPatterns on Leader {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Leader value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Leader() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Leader value)  $default,){
final _that = this;
switch (_that) {
case _Leader():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Leader value)?  $default,){
final _that = this;
switch (_that) {
case _Leader() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LeaderId id,  String handle,  ApiImage avatar)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Leader() when $default != null:
return $default(_that.id,_that.handle,_that.avatar);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LeaderId id,  String handle,  ApiImage avatar)  $default,) {final _that = this;
switch (_that) {
case _Leader():
return $default(_that.id,_that.handle,_that.avatar);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LeaderId id,  String handle,  ApiImage avatar)?  $default,) {final _that = this;
switch (_that) {
case _Leader() when $default != null:
return $default(_that.id,_that.handle,_that.avatar);case _:
  return null;

}
}

}

/// @nodoc


class _Leader implements Leader {
  const _Leader({required this.id, required this.handle, required this.avatar});
  

@override final  LeaderId id;
@override final  String handle;
@override final  ApiImage avatar;

/// Create a copy of Leader
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LeaderCopyWith<_Leader> get copyWith => __$LeaderCopyWithImpl<_Leader>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Leader&&(identical(other.id, id) || other.id == id)&&(identical(other.handle, handle) || other.handle == handle)&&(identical(other.avatar, avatar) || other.avatar == avatar));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,handle,avatar);
}

@override
String toString() {
    return 'Leader(id: $id, handle: $handle, avatar: $avatar)';
}


}

/// @nodoc
abstract mixin class _$LeaderCopyWith<$Res> implements $LeaderCopyWith<$Res> {
  factory _$LeaderCopyWith(_Leader value, $Res Function(_Leader) _then) = __$LeaderCopyWithImpl;
@override @useResult
$Res call({
 LeaderId id, String handle, ApiImage avatar
});




}
/// @nodoc
class __$LeaderCopyWithImpl<$Res>
    implements _$LeaderCopyWith<$Res> {
  __$LeaderCopyWithImpl(this._self, this._then);

  final _Leader _self;
  final $Res Function(_Leader) _then;

/// Create a copy of Leader
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? handle = null,Object? avatar = null,}) {
  return _then(_Leader(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as LeaderId,handle: null == handle ? _self.handle : handle // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

// dart format on
