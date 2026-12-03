// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'holder_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$HolderState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is HolderState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HolderState()';
}


}

/// @nodoc
class $HolderStateCopyWith<$Res>  {
$HolderStateCopyWith(HolderState _, $Res Function(HolderState) __);
}


/// Adds pattern-matching-related methods to [HolderState].
extension HolderStatePatterns on HolderState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _Success value)?  success,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _Success value)  success,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _Success():
return success(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _Success value)?  success,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Success() when success != null:
return success(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( PagedState<int> page)?  success,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.page);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( PagedState<int> page)  success,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _Success():
return success(_that.page);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( PagedState<int> page)?  success,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Success() when success != null:
return success(_that.page);case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements HolderState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'HolderState.loading()';
}


}




/// @nodoc


class _Success implements HolderState {
  const _Success(this.page);
  

 final  PagedState<int> page;

/// Create a copy of HolderState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SuccessCopyWith<_Success> get copyWith => __$SuccessCopyWithImpl<_Success>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Success&&(identical(other.page, page) || other.page == page));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page);
}

@override
String toString() {
    return 'HolderState.success(page: $page)';
}


}

/// @nodoc
abstract mixin class _$SuccessCopyWith<$Res> implements $HolderStateCopyWith<$Res> {
  factory _$SuccessCopyWith(_Success value, $Res Function(_Success) _then) = __$SuccessCopyWithImpl;
@useResult
$Res call({
 PagedState<int> page
});


$PagedStateCopyWith<int, $Res> get page;

}
/// @nodoc
class __$SuccessCopyWithImpl<$Res>
    implements _$SuccessCopyWith<$Res> {
  __$SuccessCopyWithImpl(this._self, this._then);

  final _Success _self;
  final $Res Function(_Success) _then;

/// Create a copy of HolderState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? page = null,}) {
  return _then(_Success(
null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as PagedState<int>,
  ));
}

/// Create a copy of HolderState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PagedStateCopyWith<int, $Res> get page {
  
  return $PagedStateCopyWith<int, $Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}

/// @nodoc
mixin _$HolderBox {

 PagedState<int> get page; String get label;
/// Create a copy of HolderBox
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HolderBoxCopyWith<HolderBox> get copyWith => _$HolderBoxCopyWithImpl<HolderBox>(this as HolderBox, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as HolderBox;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is HolderBox&&(identical(other.page, _this.page) || other.page == _this.page)&&(identical(other.label, _this.label) || other.label == _this.label));
}


@override
int get hashCode {
  final _this = this as HolderBox;
  return Object.hash(runtimeType,_this.page,_this.label);
}

@override
String toString() {
  final _this = this as HolderBox;
  return 'HolderBox(page: ${_this.page}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $HolderBoxCopyWith<$Res>  {
  factory $HolderBoxCopyWith(HolderBox value, $Res Function(HolderBox) _then) = _$HolderBoxCopyWithImpl;
@useResult
$Res call({
 PagedState<int> page, String label
});


$PagedStateCopyWith<int, $Res> get page;

}
/// @nodoc
class _$HolderBoxCopyWithImpl<$Res>
    implements $HolderBoxCopyWith<$Res> {
  _$HolderBoxCopyWithImpl(this._self, this._then);

  final HolderBox _self;
  final $Res Function(HolderBox) _then;

/// Create a copy of HolderBox
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? page = null,Object? label = null,}) {
  return _then(HolderBox(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as PagedState<int>,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}
/// Create a copy of HolderBox
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PagedStateCopyWith<int, $Res> get page {
  
  return $PagedStateCopyWith<int, $Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}


/// Adds pattern-matching-related methods to [HolderBox].
extension HolderBoxPatterns on HolderBox {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _HolderBox value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _HolderBox() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _HolderBox value)  $default,){
final _that = this;
switch (_that) {
case _HolderBox():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _HolderBox value)?  $default,){
final _that = this;
switch (_that) {
case _HolderBox() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( PagedState<int> page,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _HolderBox() when $default != null:
return $default(_that.page,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( PagedState<int> page,  String label)  $default,) {final _that = this;
switch (_that) {
case _HolderBox():
return $default(_that.page,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( PagedState<int> page,  String label)?  $default,) {final _that = this;
switch (_that) {
case _HolderBox() when $default != null:
return $default(_that.page,_that.label);case _:
  return null;

}
}

}

/// @nodoc


class _HolderBox implements HolderBox {
  const _HolderBox({required this.page, this.label = ''});
  

@override final  PagedState<int> page;
@override@JsonKey() final  String label;

/// Create a copy of HolderBox
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HolderBoxCopyWith<_HolderBox> get copyWith => __$HolderBoxCopyWithImpl<_HolderBox>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _HolderBox&&(identical(other.page, page) || other.page == page)&&(identical(other.label, label) || other.label == label));
}


@override
int get hashCode {
    return Object.hash(runtimeType,page,label);
}

@override
String toString() {
    return 'HolderBox(page: $page, label: $label)';
}


}

/// @nodoc
abstract mixin class _$HolderBoxCopyWith<$Res> implements $HolderBoxCopyWith<$Res> {
  factory _$HolderBoxCopyWith(_HolderBox value, $Res Function(_HolderBox) _then) = __$HolderBoxCopyWithImpl;
@override @useResult
$Res call({
 PagedState<int> page, String label
});


@override $PagedStateCopyWith<int, $Res> get page;

}
/// @nodoc
class __$HolderBoxCopyWithImpl<$Res>
    implements _$HolderBoxCopyWith<$Res> {
  __$HolderBoxCopyWithImpl(this._self, this._then);

  final _HolderBox _self;
  final $Res Function(_HolderBox) _then;

/// Create a copy of HolderBox
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? page = null,Object? label = null,}) {
  return _then(_HolderBox(
page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as PagedState<int>,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

/// Create a copy of HolderBox
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PagedStateCopyWith<int, $Res> get page {
  
  return $PagedStateCopyWith<int, $Res>(_self.page, (value) {
    return _then(_self.copyWith(page: value));
  });
}
}

// dart format on
