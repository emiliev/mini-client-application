// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'notifications_inbox_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NotificationsInboxFlowState {

/// The alert whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Alert? get preview;
/// Create a copy of NotificationsInboxFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NotificationsInboxFlowStateCopyWith<NotificationsInboxFlowState> get copyWith => _$NotificationsInboxFlowStateCopyWithImpl<NotificationsInboxFlowState>(this as NotificationsInboxFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NotificationsInboxFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NotificationsInboxFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as NotificationsInboxFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as NotificationsInboxFlowState;
  return 'NotificationsInboxFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $NotificationsInboxFlowStateCopyWith<$Res>  {
  factory $NotificationsInboxFlowStateCopyWith(NotificationsInboxFlowState value, $Res Function(NotificationsInboxFlowState) _then) = _$NotificationsInboxFlowStateCopyWithImpl;
@useResult
$Res call({
 Alert? preview
});


$AlertCopyWith<$Res>? get preview;

}
/// @nodoc
class _$NotificationsInboxFlowStateCopyWithImpl<$Res>
    implements $NotificationsInboxFlowStateCopyWith<$Res> {
  _$NotificationsInboxFlowStateCopyWithImpl(this._self, this._then);

  final NotificationsInboxFlowState _self;
  final $Res Function(NotificationsInboxFlowState) _then;

/// Create a copy of NotificationsInboxFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(NotificationsInboxFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Alert?,
  ));
}
/// Create a copy of NotificationsInboxFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AlertCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [NotificationsInboxFlowState].
extension NotificationsInboxFlowStatePatterns on NotificationsInboxFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NotificationsInboxFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NotificationsInboxFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NotificationsInboxFlowState value)  $default,){
final _that = this;
switch (_that) {
case _NotificationsInboxFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NotificationsInboxFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _NotificationsInboxFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Alert? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NotificationsInboxFlowState() when $default != null:
return $default(_that.preview);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Alert? preview)  $default,) {final _that = this;
switch (_that) {
case _NotificationsInboxFlowState():
return $default(_that.preview);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Alert? preview)?  $default,) {final _that = this;
switch (_that) {
case _NotificationsInboxFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _NotificationsInboxFlowState implements NotificationsInboxFlowState {
  const _NotificationsInboxFlowState({this.preview});
  

/// The alert whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Alert? preview;

/// Create a copy of NotificationsInboxFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NotificationsInboxFlowStateCopyWith<_NotificationsInboxFlowState> get copyWith => __$NotificationsInboxFlowStateCopyWithImpl<_NotificationsInboxFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NotificationsInboxFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'NotificationsInboxFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$NotificationsInboxFlowStateCopyWith<$Res> implements $NotificationsInboxFlowStateCopyWith<$Res> {
  factory _$NotificationsInboxFlowStateCopyWith(_NotificationsInboxFlowState value, $Res Function(_NotificationsInboxFlowState) _then) = __$NotificationsInboxFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Alert? preview
});


@override $AlertCopyWith<$Res>? get preview;

}
/// @nodoc
class __$NotificationsInboxFlowStateCopyWithImpl<$Res>
    implements _$NotificationsInboxFlowStateCopyWith<$Res> {
  __$NotificationsInboxFlowStateCopyWithImpl(this._self, this._then);

  final _NotificationsInboxFlowState _self;
  final $Res Function(_NotificationsInboxFlowState) _then;

/// Create a copy of NotificationsInboxFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_NotificationsInboxFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Alert?,
  ));
}

/// Create a copy of NotificationsInboxFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AlertCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $AlertCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
