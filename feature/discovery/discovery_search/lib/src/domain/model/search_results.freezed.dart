// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_results.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchResults {

/// The query the backend answered (trimmed, as typed).
 String get query;/// One group per type, in [SearchType] order.
 List<SearchGroup> get groups;
/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultsCopyWith<SearchResults> get copyWith => _$SearchResultsCopyWithImpl<SearchResults>(this as SearchResults, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchResults;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResults&&(identical(other.query, _this.query) || other.query == _this.query)&&const DeepCollectionEquality().equals(other.groups, _this.groups));
}


@override
int get hashCode {
  final _this = this as SearchResults;
  return Object.hash(runtimeType,_this.query,const DeepCollectionEquality().hash(_this.groups));
}

@override
String toString() {
  final _this = this as SearchResults;
  return 'SearchResults(query: ${_this.query}, groups: ${_this.groups})';
}


}

/// @nodoc
abstract mixin class $SearchResultsCopyWith<$Res>  {
  factory $SearchResultsCopyWith(SearchResults value, $Res Function(SearchResults) _then) = _$SearchResultsCopyWithImpl;
@useResult
$Res call({
 String query, List<SearchGroup> groups
});




}
/// @nodoc
class _$SearchResultsCopyWithImpl<$Res>
    implements $SearchResultsCopyWith<$Res> {
  _$SearchResultsCopyWithImpl(this._self, this._then);

  final SearchResults _self;
  final $Res Function(SearchResults) _then;

/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? query = null,Object? groups = null,}) {
  return _then(SearchResults(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,groups: null == groups ? _self.groups : groups // ignore: cast_nullable_to_non_nullable
as List<SearchGroup>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchResults].
extension SearchResultsPatterns on SearchResults {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResults value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResults value)  $default,){
final _that = this;
switch (_that) {
case _SearchResults():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResults value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String query,  List<SearchGroup> groups)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
return $default(_that.query,_that.groups);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String query,  List<SearchGroup> groups)  $default,) {final _that = this;
switch (_that) {
case _SearchResults():
return $default(_that.query,_that.groups);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String query,  List<SearchGroup> groups)?  $default,) {final _that = this;
switch (_that) {
case _SearchResults() when $default != null:
return $default(_that.query,_that.groups);case _:
  return null;

}
}

}

/// @nodoc


class _SearchResults extends SearchResults {
  const _SearchResults({required this.query, required  List<SearchGroup> groups}): _groups = groups,super._();
  

/// The query the backend answered (trimmed, as typed).
@override final  String query;
/// One group per type, in [SearchType] order.
 final  List<SearchGroup> _groups;
/// One group per type, in [SearchType] order.
@override List<SearchGroup> get groups {
  if (_groups is EqualUnmodifiableListView) return _groups;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groups);
}


/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultsCopyWith<_SearchResults> get copyWith => __$SearchResultsCopyWithImpl<_SearchResults>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResults&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.groups, _groups));
}


@override
int get hashCode {
    return Object.hash(runtimeType,query,const DeepCollectionEquality().hash(_groups));
}

@override
String toString() {
    return 'SearchResults(query: $query, groups: $groups)';
}


}

/// @nodoc
abstract mixin class _$SearchResultsCopyWith<$Res> implements $SearchResultsCopyWith<$Res> {
  factory _$SearchResultsCopyWith(_SearchResults value, $Res Function(_SearchResults) _then) = __$SearchResultsCopyWithImpl;
@override @useResult
$Res call({
 String query, List<SearchGroup> groups
});




}
/// @nodoc
class __$SearchResultsCopyWithImpl<$Res>
    implements _$SearchResultsCopyWith<$Res> {
  __$SearchResultsCopyWithImpl(this._self, this._then);

  final _SearchResults _self;
  final $Res Function(_SearchResults) _then;

/// Create a copy of SearchResults
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? query = null,Object? groups = null,}) {
  return _then(_SearchResults(
query: null == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String,groups: null == groups ? _self._groups : groups // ignore: cast_nullable_to_non_nullable
as List<SearchGroup>,
  ));
}


}

/// @nodoc
mixin _$SearchGroup {

 SearchType get type; int get total; List<SearchHit> get hits;
/// Create a copy of SearchGroup
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchGroupCopyWith<SearchGroup> get copyWith => _$SearchGroupCopyWithImpl<SearchGroup>(this as SearchGroup, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchGroup;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchGroup&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.total, _this.total) || other.total == _this.total)&&const DeepCollectionEquality().equals(other.hits, _this.hits));
}


@override
int get hashCode {
  final _this = this as SearchGroup;
  return Object.hash(runtimeType,_this.type,_this.total,const DeepCollectionEquality().hash(_this.hits));
}

@override
String toString() {
  final _this = this as SearchGroup;
  return 'SearchGroup(type: ${_this.type}, total: ${_this.total}, hits: ${_this.hits})';
}


}

/// @nodoc
abstract mixin class $SearchGroupCopyWith<$Res>  {
  factory $SearchGroupCopyWith(SearchGroup value, $Res Function(SearchGroup) _then) = _$SearchGroupCopyWithImpl;
@useResult
$Res call({
 SearchType type, int total, List<SearchHit> hits
});




}
/// @nodoc
class _$SearchGroupCopyWithImpl<$Res>
    implements $SearchGroupCopyWith<$Res> {
  _$SearchGroupCopyWithImpl(this._self, this._then);

  final SearchGroup _self;
  final $Res Function(SearchGroup) _then;

/// Create a copy of SearchGroup
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? total = null,Object? hits = null,}) {
  return _then(SearchGroup(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SearchType,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,hits: null == hits ? _self.hits : hits // ignore: cast_nullable_to_non_nullable
as List<SearchHit>,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchGroup].
extension SearchGroupPatterns on SearchGroup {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchGroup value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchGroup() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchGroup value)  $default,){
final _that = this;
switch (_that) {
case _SearchGroup():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchGroup value)?  $default,){
final _that = this;
switch (_that) {
case _SearchGroup() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SearchType type,  int total,  List<SearchHit> hits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchGroup() when $default != null:
return $default(_that.type,_that.total,_that.hits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SearchType type,  int total,  List<SearchHit> hits)  $default,) {final _that = this;
switch (_that) {
case _SearchGroup():
return $default(_that.type,_that.total,_that.hits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SearchType type,  int total,  List<SearchHit> hits)?  $default,) {final _that = this;
switch (_that) {
case _SearchGroup() when $default != null:
return $default(_that.type,_that.total,_that.hits);case _:
  return null;

}
}

}

/// @nodoc


class _SearchGroup implements SearchGroup {
  const _SearchGroup({required this.type, required this.total, required  List<SearchHit> hits}): _hits = hits;
  

@override final  SearchType type;
@override final  int total;
 final  List<SearchHit> _hits;
@override List<SearchHit> get hits {
  if (_hits is EqualUnmodifiableListView) return _hits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_hits);
}


/// Create a copy of SearchGroup
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchGroupCopyWith<_SearchGroup> get copyWith => __$SearchGroupCopyWithImpl<_SearchGroup>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchGroup&&(identical(other.type, type) || other.type == type)&&(identical(other.total, total) || other.total == total)&&const DeepCollectionEquality().equals(other.hits, _hits));
}


@override
int get hashCode {
    return Object.hash(runtimeType,type,total,const DeepCollectionEquality().hash(_hits));
}

@override
String toString() {
    return 'SearchGroup(type: $type, total: $total, hits: $hits)';
}


}

/// @nodoc
abstract mixin class _$SearchGroupCopyWith<$Res> implements $SearchGroupCopyWith<$Res> {
  factory _$SearchGroupCopyWith(_SearchGroup value, $Res Function(_SearchGroup) _then) = __$SearchGroupCopyWithImpl;
@override @useResult
$Res call({
 SearchType type, int total, List<SearchHit> hits
});




}
/// @nodoc
class __$SearchGroupCopyWithImpl<$Res>
    implements _$SearchGroupCopyWith<$Res> {
  __$SearchGroupCopyWithImpl(this._self, this._then);

  final _SearchGroup _self;
  final $Res Function(_SearchGroup) _then;

/// Create a copy of SearchGroup
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? total = null,Object? hits = null,}) {
  return _then(_SearchGroup(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SearchType,total: null == total ? _self.total : total // ignore: cast_nullable_to_non_nullable
as int,hits: null == hits ? _self._hits : hits // ignore: cast_nullable_to_non_nullable
as List<SearchHit>,
  ));
}


}

/// @nodoc
mixin _$SearchHit {

 Object? get id; String get title;/// The character's team, when it has one.
 String? get subtitle; ApiImage get image;
/// Create a copy of SearchHit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchHitCopyWith<SearchHit> get copyWith => _$SearchHitCopyWithImpl<SearchHit>(this as SearchHit, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchHit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchHit&&const DeepCollectionEquality().equals(other.id, _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.image, _this.image) || other.image == _this.image));
}


@override
int get hashCode {
  final _this = this as SearchHit;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.id),_this.title,_this.subtitle,_this.image);
}

@override
String toString() {
  final _this = this as SearchHit;
  return 'SearchHit(id: ${_this.id}, title: ${_this.title}, subtitle: ${_this.subtitle}, image: ${_this.image})';
}


}

/// @nodoc
abstract mixin class $SearchHitCopyWith<$Res>  {
  factory $SearchHitCopyWith(SearchHit value, $Res Function(SearchHit) _then) = _$SearchHitCopyWithImpl;
@useResult
$Res call({
 String title, String? subtitle, ApiImage image
});




}
/// @nodoc
class _$SearchHitCopyWithImpl<$Res>
    implements $SearchHitCopyWith<$Res> {
  _$SearchHitCopyWithImpl(this._self, this._then);

  final SearchHit _self;
  final $Res Function(SearchHit) _then;

/// Create a copy of SearchHit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? subtitle = freezed,Object? image = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchHit].
extension SearchHitPatterns on SearchHit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( CharacterHit value)?  character,TResult Function( ComicHit value)?  comic,required TResult orElse(),}){
final _that = this;
switch (_that) {
case CharacterHit() when character != null:
return character(_that);case ComicHit() when comic != null:
return comic(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( CharacterHit value)  character,required TResult Function( ComicHit value)  comic,}){
final _that = this;
switch (_that) {
case CharacterHit():
return character(_that);case ComicHit():
return comic(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( CharacterHit value)?  character,TResult? Function( ComicHit value)?  comic,}){
final _that = this;
switch (_that) {
case CharacterHit() when character != null:
return character(_that);case ComicHit() when comic != null:
return comic(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( CharacterId id,  String title,  String? subtitle,  ApiImage image)?  character,TResult Function( ComicId id,  String title,  String? subtitle,  ApiImage image)?  comic,required TResult orElse(),}) {final _that = this;
switch (_that) {
case CharacterHit() when character != null:
return character(_that.id,_that.title,_that.subtitle,_that.image);case ComicHit() when comic != null:
return comic(_that.id,_that.title,_that.subtitle,_that.image);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( CharacterId id,  String title,  String? subtitle,  ApiImage image)  character,required TResult Function( ComicId id,  String title,  String? subtitle,  ApiImage image)  comic,}) {final _that = this;
switch (_that) {
case CharacterHit():
return character(_that.id,_that.title,_that.subtitle,_that.image);case ComicHit():
return comic(_that.id,_that.title,_that.subtitle,_that.image);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( CharacterId id,  String title,  String? subtitle,  ApiImage image)?  character,TResult? Function( ComicId id,  String title,  String? subtitle,  ApiImage image)?  comic,}) {final _that = this;
switch (_that) {
case CharacterHit() when character != null:
return character(_that.id,_that.title,_that.subtitle,_that.image);case ComicHit() when comic != null:
return comic(_that.id,_that.title,_that.subtitle,_that.image);case _:
  return null;

}
}

}

/// @nodoc


class CharacterHit implements SearchHit {
  const CharacterHit({required this.id, required this.title, this.subtitle, required this.image});
  

@override final  CharacterId id;
@override final  String title;
/// The character's team, when it has one.
@override final  String? subtitle;
@override final  ApiImage image;

/// Create a copy of SearchHit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterHitCopyWith<CharacterHit> get copyWith => _$CharacterHitCopyWithImpl<CharacterHit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterHit&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,subtitle,image);
}

@override
String toString() {
    return 'SearchHit.character(id: $id, title: $title, subtitle: $subtitle, image: $image)';
}


}

/// @nodoc
abstract mixin class $CharacterHitCopyWith<$Res> implements $SearchHitCopyWith<$Res> {
  factory $CharacterHitCopyWith(CharacterHit value, $Res Function(CharacterHit) _then) = _$CharacterHitCopyWithImpl;
@override @useResult
$Res call({
 CharacterId id, String title, String? subtitle, ApiImage image
});




}
/// @nodoc
class _$CharacterHitCopyWithImpl<$Res>
    implements $CharacterHitCopyWith<$Res> {
  _$CharacterHitCopyWithImpl(this._self, this._then);

  final CharacterHit _self;
  final $Res Function(CharacterHit) _then;

/// Create a copy of SearchHit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = freezed,Object? image = null,}) {
  return _then(CharacterHit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CharacterId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

/// @nodoc


class ComicHit implements SearchHit {
  const ComicHit({required this.id, required this.title, this.subtitle, required this.image});
  

@override final  ComicId id;
@override final  String title;
/// The comic's release year.
@override final  String? subtitle;
@override final  ApiImage image;

/// Create a copy of SearchHit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicHitCopyWith<ComicHit> get copyWith => _$ComicHitCopyWithImpl<ComicHit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicHit&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.image, image) || other.image == image));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,subtitle,image);
}

@override
String toString() {
    return 'SearchHit.comic(id: $id, title: $title, subtitle: $subtitle, image: $image)';
}


}

/// @nodoc
abstract mixin class $ComicHitCopyWith<$Res> implements $SearchHitCopyWith<$Res> {
  factory $ComicHitCopyWith(ComicHit value, $Res Function(ComicHit) _then) = _$ComicHitCopyWithImpl;
@override @useResult
$Res call({
 ComicId id, String title, String? subtitle, ApiImage image
});




}
/// @nodoc
class _$ComicHitCopyWithImpl<$Res>
    implements $ComicHitCopyWith<$Res> {
  _$ComicHitCopyWithImpl(this._self, this._then);

  final ComicHit _self;
  final $Res Function(ComicHit) _then;

/// Create a copy of SearchHit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? subtitle = freezed,Object? image = null,}) {
  return _then(ComicHit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: freezed == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String?,image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

// dart format on
