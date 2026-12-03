// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_list.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PickedComic {

 ComicId get id; String get title; ApiImage get cover;
/// Create a copy of PickedComic
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PickedComicCopyWith<PickedComic> get copyWith => _$PickedComicCopyWithImpl<PickedComic>(this as PickedComic, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PickedComic;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PickedComic&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}


@override
int get hashCode {
  final _this = this as PickedComic;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover);
}

@override
String toString() {
  final _this = this as PickedComic;
  return 'PickedComic(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $PickedComicCopyWith<$Res>  {
  factory $PickedComicCopyWith(PickedComic value, $Res Function(PickedComic) _then) = _$PickedComicCopyWithImpl;
@useResult
$Res call({
 ComicId id, String title, ApiImage cover
});




}
/// @nodoc
class _$PickedComicCopyWithImpl<$Res>
    implements $PickedComicCopyWith<$Res> {
  _$PickedComicCopyWithImpl(this._self, this._then);

  final PickedComic _self;
  final $Res Function(PickedComic) _then;

/// Create a copy of PickedComic
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,}) {
  return _then(PickedComic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [PickedComic].
extension PickedComicPatterns on PickedComic {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PickedComic value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PickedComic() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PickedComic value)  $default,){
final _that = this;
switch (_that) {
case _PickedComic():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PickedComic value)?  $default,){
final _that = this;
switch (_that) {
case _PickedComic() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ComicId id,  String title,  ApiImage cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PickedComic() when $default != null:
return $default(_that.id,_that.title,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ComicId id,  String title,  ApiImage cover)  $default,) {final _that = this;
switch (_that) {
case _PickedComic():
return $default(_that.id,_that.title,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ComicId id,  String title,  ApiImage cover)?  $default,) {final _that = this;
switch (_that) {
case _PickedComic() when $default != null:
return $default(_that.id,_that.title,_that.cover);case _:
  return null;

}
}

}

/// @nodoc


class _PickedComic implements PickedComic {
  const _PickedComic({required this.id, required this.title, required this.cover});
  

@override final  ComicId id;
@override final  String title;
@override final  ApiImage cover;

/// Create a copy of PickedComic
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PickedComicCopyWith<_PickedComic> get copyWith => __$PickedComicCopyWithImpl<_PickedComic>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PickedComic&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover);
}

@override
String toString() {
    return 'PickedComic(id: $id, title: $title, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$PickedComicCopyWith<$Res> implements $PickedComicCopyWith<$Res> {
  factory _$PickedComicCopyWith(_PickedComic value, $Res Function(_PickedComic) _then) = __$PickedComicCopyWithImpl;
@override @useResult
$Res call({
 ComicId id, String title, ApiImage cover
});




}
/// @nodoc
class __$PickedComicCopyWithImpl<$Res>
    implements _$PickedComicCopyWith<$Res> {
  __$PickedComicCopyWithImpl(this._self, this._then);

  final _PickedComic _self;
  final $Res Function(_PickedComic) _then;

/// Create a copy of PickedComic
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,}) {
  return _then(_PickedComic(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

/// @nodoc
mixin _$ReadingList {

 ReadingListId get id; String get name; String get description; ReadingListVisibility get visibility; List<PickedComic> get comics;
/// Create a copy of ReadingList
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingListCopyWith<ReadingList> get copyWith => _$ReadingListCopyWithImpl<ReadingList>(this as ReadingList, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReadingList;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingList&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&const DeepCollectionEquality().equals(other.comics, _this.comics));
}


@override
int get hashCode {
  final _this = this as ReadingList;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.visibility,const DeepCollectionEquality().hash(_this.comics));
}

@override
String toString() {
  final _this = this as ReadingList;
  return 'ReadingList(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, visibility: ${_this.visibility}, comics: ${_this.comics})';
}


}

/// @nodoc
abstract mixin class $ReadingListCopyWith<$Res>  {
  factory $ReadingListCopyWith(ReadingList value, $Res Function(ReadingList) _then) = _$ReadingListCopyWithImpl;
@useResult
$Res call({
 ReadingListId id, String name, String description, ReadingListVisibility visibility, List<PickedComic> comics
});




}
/// @nodoc
class _$ReadingListCopyWithImpl<$Res>
    implements $ReadingListCopyWith<$Res> {
  _$ReadingListCopyWithImpl(this._self, this._then);

  final ReadingList _self;
  final $Res Function(ReadingList) _then;

/// Create a copy of ReadingList
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? visibility = null,Object? comics = null,}) {
  return _then(ReadingList(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ReadingListId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as ReadingListVisibility,comics: null == comics ? _self.comics : comics // ignore: cast_nullable_to_non_nullable
as List<PickedComic>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingList].
extension ReadingListPatterns on ReadingList {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingList value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingList() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingList value)  $default,){
final _that = this;
switch (_that) {
case _ReadingList():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingList value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingList() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( ReadingListId id,  String name,  String description,  ReadingListVisibility visibility,  List<PickedComic> comics)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingList() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.visibility,_that.comics);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( ReadingListId id,  String name,  String description,  ReadingListVisibility visibility,  List<PickedComic> comics)  $default,) {final _that = this;
switch (_that) {
case _ReadingList():
return $default(_that.id,_that.name,_that.description,_that.visibility,_that.comics);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( ReadingListId id,  String name,  String description,  ReadingListVisibility visibility,  List<PickedComic> comics)?  $default,) {final _that = this;
switch (_that) {
case _ReadingList() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.visibility,_that.comics);case _:
  return null;

}
}

}

/// @nodoc


class _ReadingList implements ReadingList {
  const _ReadingList({required this.id, required this.name, required this.description, required this.visibility, required  List<PickedComic> comics}): _comics = comics;
  

@override final  ReadingListId id;
@override final  String name;
@override final  String description;
@override final  ReadingListVisibility visibility;
 final  List<PickedComic> _comics;
@override List<PickedComic> get comics {
  if (_comics is EqualUnmodifiableListView) return _comics;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comics);
}


/// Create a copy of ReadingList
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingListCopyWith<_ReadingList> get copyWith => __$ReadingListCopyWithImpl<_ReadingList>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingList&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&const DeepCollectionEquality().equals(other.comics, _comics));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,visibility,const DeepCollectionEquality().hash(_comics));
}

@override
String toString() {
    return 'ReadingList(id: $id, name: $name, description: $description, visibility: $visibility, comics: $comics)';
}


}

/// @nodoc
abstract mixin class _$ReadingListCopyWith<$Res> implements $ReadingListCopyWith<$Res> {
  factory _$ReadingListCopyWith(_ReadingList value, $Res Function(_ReadingList) _then) = __$ReadingListCopyWithImpl;
@override @useResult
$Res call({
 ReadingListId id, String name, String description, ReadingListVisibility visibility, List<PickedComic> comics
});




}
/// @nodoc
class __$ReadingListCopyWithImpl<$Res>
    implements _$ReadingListCopyWith<$Res> {
  __$ReadingListCopyWithImpl(this._self, this._then);

  final _ReadingList _self;
  final $Res Function(_ReadingList) _then;

/// Create a copy of ReadingList
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? visibility = null,Object? comics = null,}) {
  return _then(_ReadingList(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ReadingListId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as ReadingListVisibility,comics: null == comics ? _self._comics : comics // ignore: cast_nullable_to_non_nullable
as List<PickedComic>,
  ));
}


}

/// @nodoc
mixin _$ReadingListDraft {

 String get name; String get description; ReadingListVisibility get visibility; List<ComicId> get comicIds;
/// Create a copy of ReadingListDraft
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingListDraftCopyWith<ReadingListDraft> get copyWith => _$ReadingListDraftCopyWithImpl<ReadingListDraft>(this as ReadingListDraft, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ReadingListDraft;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingListDraft&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&const DeepCollectionEquality().equals(other.comicIds, _this.comicIds));
}


@override
int get hashCode {
  final _this = this as ReadingListDraft;
  return Object.hash(runtimeType,_this.name,_this.description,_this.visibility,const DeepCollectionEquality().hash(_this.comicIds));
}

@override
String toString() {
  final _this = this as ReadingListDraft;
  return 'ReadingListDraft(name: ${_this.name}, description: ${_this.description}, visibility: ${_this.visibility}, comicIds: ${_this.comicIds})';
}


}

/// @nodoc
abstract mixin class $ReadingListDraftCopyWith<$Res>  {
  factory $ReadingListDraftCopyWith(ReadingListDraft value, $Res Function(ReadingListDraft) _then) = _$ReadingListDraftCopyWithImpl;
@useResult
$Res call({
 String name, String description, ReadingListVisibility visibility, List<ComicId> comicIds
});




}
/// @nodoc
class _$ReadingListDraftCopyWithImpl<$Res>
    implements $ReadingListDraftCopyWith<$Res> {
  _$ReadingListDraftCopyWithImpl(this._self, this._then);

  final ReadingListDraft _self;
  final $Res Function(ReadingListDraft) _then;

/// Create a copy of ReadingListDraft
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? visibility = null,Object? comicIds = null,}) {
  return _then(ReadingListDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as ReadingListVisibility,comicIds: null == comicIds ? _self.comicIds : comicIds // ignore: cast_nullable_to_non_nullable
as List<ComicId>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingListDraft].
extension ReadingListDraftPatterns on ReadingListDraft {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingListDraft value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingListDraft() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingListDraft value)  $default,){
final _that = this;
switch (_that) {
case _ReadingListDraft():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingListDraft value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingListDraft() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  ReadingListVisibility visibility,  List<ComicId> comicIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingListDraft() when $default != null:
return $default(_that.name,_that.description,_that.visibility,_that.comicIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  ReadingListVisibility visibility,  List<ComicId> comicIds)  $default,) {final _that = this;
switch (_that) {
case _ReadingListDraft():
return $default(_that.name,_that.description,_that.visibility,_that.comicIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  ReadingListVisibility visibility,  List<ComicId> comicIds)?  $default,) {final _that = this;
switch (_that) {
case _ReadingListDraft() when $default != null:
return $default(_that.name,_that.description,_that.visibility,_that.comicIds);case _:
  return null;

}
}

}

/// @nodoc


class _ReadingListDraft extends ReadingListDraft {
  const _ReadingListDraft({required this.name, required this.description, required this.visibility, required  List<ComicId> comicIds}): _comicIds = comicIds,super._();
  

@override final  String name;
@override final  String description;
@override final  ReadingListVisibility visibility;
 final  List<ComicId> _comicIds;
@override List<ComicId> get comicIds {
  if (_comicIds is EqualUnmodifiableListView) return _comicIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comicIds);
}


/// Create a copy of ReadingListDraft
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingListDraftCopyWith<_ReadingListDraft> get copyWith => __$ReadingListDraftCopyWithImpl<_ReadingListDraft>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingListDraft&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&const DeepCollectionEquality().equals(other.comicIds, _comicIds));
}


@override
int get hashCode {
    return Object.hash(runtimeType,name,description,visibility,const DeepCollectionEquality().hash(_comicIds));
}

@override
String toString() {
    return 'ReadingListDraft(name: $name, description: $description, visibility: $visibility, comicIds: $comicIds)';
}


}

/// @nodoc
abstract mixin class _$ReadingListDraftCopyWith<$Res> implements $ReadingListDraftCopyWith<$Res> {
  factory _$ReadingListDraftCopyWith(_ReadingListDraft value, $Res Function(_ReadingListDraft) _then) = __$ReadingListDraftCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, ReadingListVisibility visibility, List<ComicId> comicIds
});




}
/// @nodoc
class __$ReadingListDraftCopyWithImpl<$Res>
    implements _$ReadingListDraftCopyWith<$Res> {
  __$ReadingListDraftCopyWithImpl(this._self, this._then);

  final _ReadingListDraft _self;
  final $Res Function(_ReadingListDraft) _then;

/// Create a copy of ReadingListDraft
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? visibility = null,Object? comicIds = null,}) {
  return _then(_ReadingListDraft(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as ReadingListVisibility,comicIds: null == comicIds ? _self._comicIds : comicIds // ignore: cast_nullable_to_non_nullable
as List<ComicId>,
  ));
}


}

// dart format on
