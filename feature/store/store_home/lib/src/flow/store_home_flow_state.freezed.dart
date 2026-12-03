// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'store_home_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$StoreHomeFlowState {

/// The flow opened at this category (`/store/categories/:id`): the
/// category page is its only page, so Back leaves the flow (to the
/// store route below it, T-0049's nested back stack).
 OpenCategory? get rootCategory;/// The category whose page is open above the store home.
 OpenCategory? get category;
/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$StoreHomeFlowStateCopyWith<StoreHomeFlowState> get copyWith => _$StoreHomeFlowStateCopyWithImpl<StoreHomeFlowState>(this as StoreHomeFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as StoreHomeFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is StoreHomeFlowState&&(identical(other.rootCategory, _this.rootCategory) || other.rootCategory == _this.rootCategory)&&(identical(other.category, _this.category) || other.category == _this.category));
}


@override
int get hashCode {
  final _this = this as StoreHomeFlowState;
  return Object.hash(runtimeType,_this.rootCategory,_this.category);
}

@override
String toString() {
  final _this = this as StoreHomeFlowState;
  return 'StoreHomeFlowState(rootCategory: ${_this.rootCategory}, category: ${_this.category})';
}


}

/// @nodoc
abstract mixin class $StoreHomeFlowStateCopyWith<$Res>  {
  factory $StoreHomeFlowStateCopyWith(StoreHomeFlowState value, $Res Function(StoreHomeFlowState) _then) = _$StoreHomeFlowStateCopyWithImpl;
@useResult
$Res call({
 OpenCategory? rootCategory, OpenCategory? category
});


$OpenCategoryCopyWith<$Res>? get rootCategory;$OpenCategoryCopyWith<$Res>? get category;

}
/// @nodoc
class _$StoreHomeFlowStateCopyWithImpl<$Res>
    implements $StoreHomeFlowStateCopyWith<$Res> {
  _$StoreHomeFlowStateCopyWithImpl(this._self, this._then);

  final StoreHomeFlowState _self;
  final $Res Function(StoreHomeFlowState) _then;

/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? rootCategory = freezed,Object? category = freezed,}) {
  return _then(StoreHomeFlowState(
rootCategory: freezed == rootCategory ? _self.rootCategory : rootCategory // ignore: cast_nullable_to_non_nullable
as OpenCategory?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as OpenCategory?,
  ));
}
/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenCategoryCopyWith<$Res>? get rootCategory {
    if (_self.rootCategory == null) {
    return null;
  }

  return $OpenCategoryCopyWith<$Res>(_self.rootCategory!, (value) {
    return _then(_self.copyWith(rootCategory: value));
  });
}/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenCategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $OpenCategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}


/// Adds pattern-matching-related methods to [StoreHomeFlowState].
extension StoreHomeFlowStatePatterns on StoreHomeFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _StoreHomeFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _StoreHomeFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _StoreHomeFlowState value)  $default,){
final _that = this;
switch (_that) {
case _StoreHomeFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _StoreHomeFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _StoreHomeFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OpenCategory? rootCategory,  OpenCategory? category)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _StoreHomeFlowState() when $default != null:
return $default(_that.rootCategory,_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OpenCategory? rootCategory,  OpenCategory? category)  $default,) {final _that = this;
switch (_that) {
case _StoreHomeFlowState():
return $default(_that.rootCategory,_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OpenCategory? rootCategory,  OpenCategory? category)?  $default,) {final _that = this;
switch (_that) {
case _StoreHomeFlowState() when $default != null:
return $default(_that.rootCategory,_that.category);case _:
  return null;

}
}

}

/// @nodoc


class _StoreHomeFlowState implements StoreHomeFlowState {
  const _StoreHomeFlowState({this.rootCategory, this.category});
  

/// The flow opened at this category (`/store/categories/:id`): the
/// category page is its only page, so Back leaves the flow (to the
/// store route below it, T-0049's nested back stack).
@override final  OpenCategory? rootCategory;
/// The category whose page is open above the store home.
@override final  OpenCategory? category;

/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$StoreHomeFlowStateCopyWith<_StoreHomeFlowState> get copyWith => __$StoreHomeFlowStateCopyWithImpl<_StoreHomeFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _StoreHomeFlowState&&(identical(other.rootCategory, rootCategory) || other.rootCategory == rootCategory)&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode {
    return Object.hash(runtimeType,rootCategory,category);
}

@override
String toString() {
    return 'StoreHomeFlowState(rootCategory: $rootCategory, category: $category)';
}


}

/// @nodoc
abstract mixin class _$StoreHomeFlowStateCopyWith<$Res> implements $StoreHomeFlowStateCopyWith<$Res> {
  factory _$StoreHomeFlowStateCopyWith(_StoreHomeFlowState value, $Res Function(_StoreHomeFlowState) _then) = __$StoreHomeFlowStateCopyWithImpl;
@override @useResult
$Res call({
 OpenCategory? rootCategory, OpenCategory? category
});


@override $OpenCategoryCopyWith<$Res>? get rootCategory;@override $OpenCategoryCopyWith<$Res>? get category;

}
/// @nodoc
class __$StoreHomeFlowStateCopyWithImpl<$Res>
    implements _$StoreHomeFlowStateCopyWith<$Res> {
  __$StoreHomeFlowStateCopyWithImpl(this._self, this._then);

  final _StoreHomeFlowState _self;
  final $Res Function(_StoreHomeFlowState) _then;

/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? rootCategory = freezed,Object? category = freezed,}) {
  return _then(_StoreHomeFlowState(
rootCategory: freezed == rootCategory ? _self.rootCategory : rootCategory // ignore: cast_nullable_to_non_nullable
as OpenCategory?,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as OpenCategory?,
  ));
}

/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenCategoryCopyWith<$Res>? get rootCategory {
    if (_self.rootCategory == null) {
    return null;
  }

  return $OpenCategoryCopyWith<$Res>(_self.rootCategory!, (value) {
    return _then(_self.copyWith(rootCategory: value));
  });
}/// Create a copy of StoreHomeFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$OpenCategoryCopyWith<$Res>? get category {
    if (_self.category == null) {
    return null;
  }

  return $OpenCategoryCopyWith<$Res>(_self.category!, (value) {
    return _then(_self.copyWith(category: value));
  });
}
}

/// @nodoc
mixin _$OpenCategory {

 CategoryId get id; String? get name;
/// Create a copy of OpenCategory
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OpenCategoryCopyWith<OpenCategory> get copyWith => _$OpenCategoryCopyWithImpl<OpenCategory>(this as OpenCategory, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OpenCategory;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OpenCategory&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name));
}


@override
int get hashCode {
  final _this = this as OpenCategory;
  return Object.hash(runtimeType,_this.id,_this.name);
}

@override
String toString() {
  final _this = this as OpenCategory;
  return 'OpenCategory(id: ${_this.id}, name: ${_this.name})';
}


}

/// @nodoc
abstract mixin class $OpenCategoryCopyWith<$Res>  {
  factory $OpenCategoryCopyWith(OpenCategory value, $Res Function(OpenCategory) _then) = _$OpenCategoryCopyWithImpl;
@useResult
$Res call({
 CategoryId id, String? name
});




}
/// @nodoc
class _$OpenCategoryCopyWithImpl<$Res>
    implements $OpenCategoryCopyWith<$Res> {
  _$OpenCategoryCopyWithImpl(this._self, this._then);

  final OpenCategory _self;
  final $Res Function(OpenCategory) _then;

/// Create a copy of OpenCategory
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,}) {
  return _then(OpenCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CategoryId,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [OpenCategory].
extension OpenCategoryPatterns on OpenCategory {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OpenCategory value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OpenCategory() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OpenCategory value)  $default,){
final _that = this;
switch (_that) {
case _OpenCategory():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OpenCategory value)?  $default,){
final _that = this;
switch (_that) {
case _OpenCategory() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CategoryId id,  String? name)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OpenCategory() when $default != null:
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CategoryId id,  String? name)  $default,) {final _that = this;
switch (_that) {
case _OpenCategory():
return $default(_that.id,_that.name);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CategoryId id,  String? name)?  $default,) {final _that = this;
switch (_that) {
case _OpenCategory() when $default != null:
return $default(_that.id,_that.name);case _:
  return null;

}
}

}

/// @nodoc


class _OpenCategory implements OpenCategory {
  const _OpenCategory({required this.id, this.name});
  

@override final  CategoryId id;
@override final  String? name;

/// Create a copy of OpenCategory
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OpenCategoryCopyWith<_OpenCategory> get copyWith => __$OpenCategoryCopyWithImpl<_OpenCategory>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OpenCategory&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name);
}

@override
String toString() {
    return 'OpenCategory(id: $id, name: $name)';
}


}

/// @nodoc
abstract mixin class _$OpenCategoryCopyWith<$Res> implements $OpenCategoryCopyWith<$Res> {
  factory _$OpenCategoryCopyWith(_OpenCategory value, $Res Function(_OpenCategory) _then) = __$OpenCategoryCopyWithImpl;
@override @useResult
$Res call({
 CategoryId id, String? name
});




}
/// @nodoc
class __$OpenCategoryCopyWithImpl<$Res>
    implements _$OpenCategoryCopyWith<$Res> {
  __$OpenCategoryCopyWithImpl(this._self, this._then);

  final _OpenCategory _self;
  final $Res Function(_OpenCategory) _then;

/// Create a copy of OpenCategory
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,}) {
  return _then(_OpenCategory(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CategoryId,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
