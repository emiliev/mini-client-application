// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'news_article_flow_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$NewsArticleFlowState {

/// The article the flow opened on; the flow starts from the id alone (plan 01 §4.4).
 ArticleId get articleId;
/// Create a copy of NewsArticleFlowState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NewsArticleFlowStateCopyWith<NewsArticleFlowState> get copyWith => _$NewsArticleFlowStateCopyWithImpl<NewsArticleFlowState>(this as NewsArticleFlowState, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as NewsArticleFlowState;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NewsArticleFlowState&&(identical(other.articleId, _this.articleId) || other.articleId == _this.articleId));
}


@override
int get hashCode {
  final _this = this as NewsArticleFlowState;
  return Object.hash(runtimeType,_this.articleId);
}

@override
String toString() {
  final _this = this as NewsArticleFlowState;
  return 'NewsArticleFlowState(articleId: ${_this.articleId})';
}


}

/// @nodoc
abstract mixin class $NewsArticleFlowStateCopyWith<$Res>  {
  factory $NewsArticleFlowStateCopyWith(NewsArticleFlowState value, $Res Function(NewsArticleFlowState) _then) = _$NewsArticleFlowStateCopyWithImpl;
@useResult
$Res call({
 ArticleId articleId
});




}
/// @nodoc
class _$NewsArticleFlowStateCopyWithImpl<$Res>
    implements $NewsArticleFlowStateCopyWith<$Res> {
  _$NewsArticleFlowStateCopyWithImpl(this._self, this._then);

  final NewsArticleFlowState _self;
  final $Res Function(NewsArticleFlowState) _then;

/// Create a copy of NewsArticleFlowState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? articleId = null,}) {
  return _then(NewsArticleFlowState(
articleId: null == articleId ? _self.articleId : articleId // ignore: cast_nullable_to_non_nullable
as ArticleId,
  ));
}

}


/// Adds pattern-matching-related methods to [NewsArticleFlowState].
extension NewsArticleFlowStatePatterns on NewsArticleFlowState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NewsArticleFlowState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NewsArticleFlowState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NewsArticleFlowState value)  $default,){
final _that = this;
switch (_that) {
case _NewsArticleFlowState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NewsArticleFlowState value)?  $default,){
final _that = this;
switch (_that) {
case _NewsArticleFlowState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ArticleId articleId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NewsArticleFlowState() when $default != null:
return $default(_that.articleId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ArticleId articleId)  $default,) {final _that = this;
switch (_that) {
case _NewsArticleFlowState():
return $default(_that.articleId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ArticleId articleId)?  $default,) {final _that = this;
switch (_that) {
case _NewsArticleFlowState() when $default != null:
return $default(_that.articleId);case _:
  return null;

}
}

}

/// @nodoc


class _NewsArticleFlowState implements NewsArticleFlowState {
  const _NewsArticleFlowState({required this.articleId});
  

/// The article the flow opened on; the flow starts from the id alone (plan 01 §4.4).
@override final  ArticleId articleId;

/// Create a copy of NewsArticleFlowState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NewsArticleFlowStateCopyWith<_NewsArticleFlowState> get copyWith => __$NewsArticleFlowStateCopyWithImpl<_NewsArticleFlowState>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NewsArticleFlowState&&(identical(other.articleId, articleId) || other.articleId == articleId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,articleId);
}

@override
String toString() {
    return 'NewsArticleFlowState(articleId: $articleId)';
}


}

/// @nodoc
abstract mixin class _$NewsArticleFlowStateCopyWith<$Res> implements $NewsArticleFlowStateCopyWith<$Res> {
  factory _$NewsArticleFlowStateCopyWith(_NewsArticleFlowState value, $Res Function(_NewsArticleFlowState) _then) = __$NewsArticleFlowStateCopyWithImpl;
@override @useResult
$Res call({
 ArticleId articleId
});




}
/// @nodoc
class __$NewsArticleFlowStateCopyWithImpl<$Res>
    implements _$NewsArticleFlowStateCopyWith<$Res> {
  __$NewsArticleFlowStateCopyWithImpl(this._self, this._then);

  final _NewsArticleFlowState _self;
  final $Res Function(_NewsArticleFlowState) _then;

/// Create a copy of NewsArticleFlowState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? articleId = null,}) {
  return _then(_NewsArticleFlowState(
articleId: null == articleId ? _self.articleId : articleId // ignore: cast_nullable_to_non_nullable
as ArticleId,
  ));
}


}

// dart format on
