// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_signin_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthSignInFlowState {

/// What the user is signing in for; null says nothing.
 SignInReason? get reason;/// The accounts "Use a demo account" offers; none hides the helper.
 List<DemoAccount> get demoAccounts;
/// Create a copy of AuthSignInFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthSignInFlowStateCopyWith<AuthSignInFlowState> get copyWith => _$AuthSignInFlowStateCopyWithImpl<AuthSignInFlowState>(this as AuthSignInFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as AuthSignInFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthSignInFlowState&&(identical(other.reason, _this.reason) || other.reason == _this.reason)&&const DeepCollectionEquality().equals(other.demoAccounts, _this.demoAccounts));
}


@override
int get hashCode {
  final _this = this as AuthSignInFlowState;
  return Object.hash(runtimeType,_this.reason,const DeepCollectionEquality().hash(_this.demoAccounts));
}

@override
String toString() {
  final _this = this as AuthSignInFlowState;
  return 'AuthSignInFlowState(reason: ${_this.reason}, demoAccounts: ${_this.demoAccounts})';
}


}

/// @nodoc
abstract mixin class $AuthSignInFlowStateCopyWith<$Res>  {
  factory $AuthSignInFlowStateCopyWith(AuthSignInFlowState value, $Res Function(AuthSignInFlowState) _then) = _$AuthSignInFlowStateCopyWithImpl;
@useResult
$Res call({
 SignInReason? reason, List<DemoAccount> demoAccounts
});




}
/// @nodoc
class _$AuthSignInFlowStateCopyWithImpl<$Res>
    implements $AuthSignInFlowStateCopyWith<$Res> {
  _$AuthSignInFlowStateCopyWithImpl(this._self, this._then);

  final AuthSignInFlowState _self;
  final $Res Function(AuthSignInFlowState) _then;

/// Create a copy of AuthSignInFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? reason = freezed,Object? demoAccounts = null,}) {
  return _then(AuthSignInFlowState(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as SignInReason?,demoAccounts: null == demoAccounts ? _self.demoAccounts : demoAccounts // ignore: cast_nullable_to_non_nullable
as List<DemoAccount>,
  ));
}

}


/// Adds pattern-matching-related methods to [AuthSignInFlowState].
extension AuthSignInFlowStatePatterns on AuthSignInFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthSignInFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthSignInFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthSignInFlowState value)  $default,){
final _that = this;
switch (_that) {
case _AuthSignInFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthSignInFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthSignInFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SignInReason? reason,  List<DemoAccount> demoAccounts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthSignInFlowState() when $default != null:
return $default(_that.reason,_that.demoAccounts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SignInReason? reason,  List<DemoAccount> demoAccounts)  $default,) {final _that = this;
switch (_that) {
case _AuthSignInFlowState():
return $default(_that.reason,_that.demoAccounts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SignInReason? reason,  List<DemoAccount> demoAccounts)?  $default,) {final _that = this;
switch (_that) {
case _AuthSignInFlowState() when $default != null:
return $default(_that.reason,_that.demoAccounts);case _:
  return null;

}
}

}

/// @nodoc


class _AuthSignInFlowState implements AuthSignInFlowState {
  const _AuthSignInFlowState({this.reason,  List<DemoAccount> demoAccounts = const <DemoAccount>[]}): _demoAccounts = demoAccounts;
  

/// What the user is signing in for; null says nothing.
@override final  SignInReason? reason;
/// The accounts "Use a demo account" offers; none hides the helper.
 final  List<DemoAccount> _demoAccounts;
/// The accounts "Use a demo account" offers; none hides the helper.
@override@JsonKey() List<DemoAccount> get demoAccounts {
  if (_demoAccounts is EqualUnmodifiableListView) return _demoAccounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_demoAccounts);
}


/// Create a copy of AuthSignInFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthSignInFlowStateCopyWith<_AuthSignInFlowState> get copyWith => __$AuthSignInFlowStateCopyWithImpl<_AuthSignInFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthSignInFlowState&&(identical(other.reason, reason) || other.reason == reason)&&const DeepCollectionEquality().equals(other.demoAccounts, _demoAccounts));
}


@override
int get hashCode {
    return Object.hash(runtimeType,reason,const DeepCollectionEquality().hash(_demoAccounts));
}

@override
String toString() {
    return 'AuthSignInFlowState(reason: $reason, demoAccounts: $demoAccounts)';
}


}

/// @nodoc
abstract mixin class _$AuthSignInFlowStateCopyWith<$Res> implements $AuthSignInFlowStateCopyWith<$Res> {
  factory _$AuthSignInFlowStateCopyWith(_AuthSignInFlowState value, $Res Function(_AuthSignInFlowState) _then) = __$AuthSignInFlowStateCopyWithImpl;
@override @useResult
$Res call({
 SignInReason? reason, List<DemoAccount> demoAccounts
});




}
/// @nodoc
class __$AuthSignInFlowStateCopyWithImpl<$Res>
    implements _$AuthSignInFlowStateCopyWith<$Res> {
  __$AuthSignInFlowStateCopyWithImpl(this._self, this._then);

  final _AuthSignInFlowState _self;
  final $Res Function(_AuthSignInFlowState) _then;

/// Create a copy of AuthSignInFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? reason = freezed,Object? demoAccounts = null,}) {
  return _then(_AuthSignInFlowState(
reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as SignInReason?,demoAccounts: null == demoAccounts ? _self._demoAccounts : demoAccounts // ignore: cast_nullable_to_non_nullable
as List<DemoAccount>,
  ));
}


}

// dart format on
