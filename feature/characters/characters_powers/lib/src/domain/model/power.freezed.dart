// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'power.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Power {

 PowerId get id; String get name; String get category; int get rank; bool get rare;
/// Create a copy of Power
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PowerCopyWith<Power> get copyWith => _$PowerCopyWithImpl<Power>(this as Power, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Power;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Power&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.rare, _this.rare) || other.rare == _this.rare));
}


@override
int get hashCode {
  final _this = this as Power;
  return Object.hash(runtimeType,_this.id,_this.name,_this.category,_this.rank,_this.rare);
}

@override
String toString() {
  final _this = this as Power;
  return 'Power(id: ${_this.id}, name: ${_this.name}, category: ${_this.category}, rank: ${_this.rank}, rare: ${_this.rare})';
}


}

/// @nodoc
abstract mixin class $PowerCopyWith<$Res>  {
  factory $PowerCopyWith(Power value, $Res Function(Power) _then) = _$PowerCopyWithImpl;
@useResult
$Res call({
 PowerId id, String name, String category, int rank, bool rare
});




}
/// @nodoc
class _$PowerCopyWithImpl<$Res>
    implements $PowerCopyWith<$Res> {
  _$PowerCopyWithImpl(this._self, this._then);

  final Power _self;
  final $Res Function(Power) _then;

/// Create a copy of Power
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? category = null,Object? rank = null,Object? rare = null,}) {
  return _then(Power(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as PowerId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,rare: null == rare ? _self.rare : rare // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [Power].
extension PowerPatterns on Power {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Power value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Power() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Power value)  $default,){
final _that = this;
switch (_that) {
case _Power():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Power value)?  $default,){
final _that = this;
switch (_that) {
case _Power() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PowerId id,  String name,  String category,  int rank,  bool rare)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Power() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.rank,_that.rare);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PowerId id,  String name,  String category,  int rank,  bool rare)  $default,) {final _that = this;
switch (_that) {
case _Power():
return $default(_that.id,_that.name,_that.category,_that.rank,_that.rare);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PowerId id,  String name,  String category,  int rank,  bool rare)?  $default,) {final _that = this;
switch (_that) {
case _Power() when $default != null:
return $default(_that.id,_that.name,_that.category,_that.rank,_that.rare);case _:
  return null;

}
}

}

/// @nodoc


class _Power implements Power {
  const _Power({required this.id, required this.name, required this.category, required this.rank, required this.rare});
  

@override final  PowerId id;
@override final  String name;
@override final  String category;
@override final  int rank;
@override final  bool rare;

/// Create a copy of Power
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PowerCopyWith<_Power> get copyWith => __$PowerCopyWithImpl<_Power>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Power&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.category, category) || other.category == category)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.rare, rare) || other.rare == rare));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,category,rank,rare);
}

@override
String toString() {
    return 'Power(id: $id, name: $name, category: $category, rank: $rank, rare: $rare)';
}


}

/// @nodoc
abstract mixin class _$PowerCopyWith<$Res> implements $PowerCopyWith<$Res> {
  factory _$PowerCopyWith(_Power value, $Res Function(_Power) _then) = __$PowerCopyWithImpl;
@override @useResult
$Res call({
 PowerId id, String name, String category, int rank, bool rare
});




}
/// @nodoc
class __$PowerCopyWithImpl<$Res>
    implements _$PowerCopyWith<$Res> {
  __$PowerCopyWithImpl(this._self, this._then);

  final _Power _self;
  final $Res Function(_Power) _then;

/// Create a copy of Power
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? category = null,Object? rank = null,Object? rare = null,}) {
  return _then(_Power(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as PowerId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,rank: null == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int,rare: null == rare ? _self.rare : rare // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
