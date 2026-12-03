// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'offline_downloads_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OfflineDownloadsFlowState {

/// The download whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
 Download? get preview;
/// Create a copy of OfflineDownloadsFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OfflineDownloadsFlowStateCopyWith<OfflineDownloadsFlowState> get copyWith => _$OfflineDownloadsFlowStateCopyWithImpl<OfflineDownloadsFlowState>(this as OfflineDownloadsFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OfflineDownloadsFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OfflineDownloadsFlowState&&(identical(other.preview, _this.preview) || other.preview == _this.preview));
}


@override
int get hashCode {
  final _this = this as OfflineDownloadsFlowState;
  return Object.hash(runtimeType,_this.preview);
}

@override
String toString() {
  final _this = this as OfflineDownloadsFlowState;
  return 'OfflineDownloadsFlowState(preview: ${_this.preview})';
}


}

/// @nodoc
abstract mixin class $OfflineDownloadsFlowStateCopyWith<$Res>  {
  factory $OfflineDownloadsFlowStateCopyWith(OfflineDownloadsFlowState value, $Res Function(OfflineDownloadsFlowState) _then) = _$OfflineDownloadsFlowStateCopyWithImpl;
@useResult
$Res call({
 Download? preview
});


$DownloadCopyWith<$Res>? get preview;

}
/// @nodoc
class _$OfflineDownloadsFlowStateCopyWithImpl<$Res>
    implements $OfflineDownloadsFlowStateCopyWith<$Res> {
  _$OfflineDownloadsFlowStateCopyWithImpl(this._self, this._then);

  final OfflineDownloadsFlowState _self;
  final $Res Function(OfflineDownloadsFlowState) _then;

/// Create a copy of OfflineDownloadsFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? preview = freezed,}) {
  return _then(OfflineDownloadsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Download?,
  ));
}
/// Create a copy of OfflineDownloadsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $DownloadCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}


/// Adds pattern-matching-related methods to [OfflineDownloadsFlowState].
extension OfflineDownloadsFlowStatePatterns on OfflineDownloadsFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OfflineDownloadsFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OfflineDownloadsFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OfflineDownloadsFlowState value)  $default,){
final _that = this;
switch (_that) {
case _OfflineDownloadsFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OfflineDownloadsFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _OfflineDownloadsFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Download? preview)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OfflineDownloadsFlowState() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Download? preview)  $default,) {final _that = this;
switch (_that) {
case _OfflineDownloadsFlowState():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Download? preview)?  $default,) {final _that = this;
switch (_that) {
case _OfflineDownloadsFlowState() when $default != null:
return $default(_that.preview);case _:
  return null;

}
}

}

/// @nodoc


class _OfflineDownloadsFlowState implements OfflineDownloadsFlowState {
  const _OfflineDownloadsFlowState({this.preview});
  

/// The download whose preview is open: the summary the list loaded, so
/// the preview needs no second request and the repository stays stateless.
@override final  Download? preview;

/// Create a copy of OfflineDownloadsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OfflineDownloadsFlowStateCopyWith<_OfflineDownloadsFlowState> get copyWith => __$OfflineDownloadsFlowStateCopyWithImpl<_OfflineDownloadsFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OfflineDownloadsFlowState&&(identical(other.preview, preview) || other.preview == preview));
}


@override
int get hashCode {
    return Object.hash(runtimeType,preview);
}

@override
String toString() {
    return 'OfflineDownloadsFlowState(preview: $preview)';
}


}

/// @nodoc
abstract mixin class _$OfflineDownloadsFlowStateCopyWith<$Res> implements $OfflineDownloadsFlowStateCopyWith<$Res> {
  factory _$OfflineDownloadsFlowStateCopyWith(_OfflineDownloadsFlowState value, $Res Function(_OfflineDownloadsFlowState) _then) = __$OfflineDownloadsFlowStateCopyWithImpl;
@override @useResult
$Res call({
 Download? preview
});


@override $DownloadCopyWith<$Res>? get preview;

}
/// @nodoc
class __$OfflineDownloadsFlowStateCopyWithImpl<$Res>
    implements _$OfflineDownloadsFlowStateCopyWith<$Res> {
  __$OfflineDownloadsFlowStateCopyWithImpl(this._self, this._then);

  final _OfflineDownloadsFlowState _self;
  final $Res Function(_OfflineDownloadsFlowState) _then;

/// Create a copy of OfflineDownloadsFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? preview = freezed,}) {
  return _then(_OfflineDownloadsFlowState(
preview: freezed == preview ? _self.preview : preview // ignore: cast_nullable_to_non_nullable
as Download?,
  ));
}

/// Create a copy of OfflineDownloadsFlowState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$DownloadCopyWith<$Res>? get preview {
    if (_self.preview == null) {
    return null;
  }

  return $DownloadCopyWith<$Res>(_self.preview!, (value) {
    return _then(_self.copyWith(preview: value));
  });
}
}

// dart format on
