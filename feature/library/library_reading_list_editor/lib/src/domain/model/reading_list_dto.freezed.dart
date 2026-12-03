// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reading_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReadingListDto {

 String get id; String get name;/// Always a string (`""` when there is none).
 String get description;/// `private` or `public`.
 String get visibility; int get itemCount;/// An ISO-8601 instant, kept as text so it round-trips.
 String get updatedAt;/// The comics in the stored order.
 List<ReadingListItemDto> get items;
/// Create a copy of ReadingListDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingListDtoCopyWith<ReadingListDto> get copyWith => _$ReadingListDtoCopyWithImpl<ReadingListDto>(this as ReadingListDto, _$identity);

  /// Serializes this ReadingListDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadingListDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingListDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadingListDto;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.visibility,_this.itemCount,_this.updatedAt,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ReadingListDto;
  return 'ReadingListDto(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, visibility: ${_this.visibility}, itemCount: ${_this.itemCount}, updatedAt: ${_this.updatedAt}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ReadingListDtoCopyWith<$Res>  {
  factory $ReadingListDtoCopyWith(ReadingListDto value, $Res Function(ReadingListDto) _then) = _$ReadingListDtoCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String visibility, int itemCount, String updatedAt, List<ReadingListItemDto> items
});




}
/// @nodoc
class _$ReadingListDtoCopyWithImpl<$Res>
    implements $ReadingListDtoCopyWith<$Res> {
  _$ReadingListDtoCopyWithImpl(this._self, this._then);

  final ReadingListDto _self;
  final $Res Function(ReadingListDto) _then;

/// Create a copy of ReadingListDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? visibility = null,Object? itemCount = null,Object? updatedAt = null,Object? items = null,}) {
  return _then(ReadingListDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ReadingListItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingListDto].
extension ReadingListDtoPatterns on ReadingListDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingListDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingListDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingListDto value)  $default,){
final _that = this;
switch (_that) {
case _ReadingListDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingListDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingListDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String visibility,  int itemCount,  String updatedAt,  List<ReadingListItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingListDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.visibility,_that.itemCount,_that.updatedAt,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String visibility,  int itemCount,  String updatedAt,  List<ReadingListItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _ReadingListDto():
return $default(_that.id,_that.name,_that.description,_that.visibility,_that.itemCount,_that.updatedAt,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String visibility,  int itemCount,  String updatedAt,  List<ReadingListItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _ReadingListDto() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.visibility,_that.itemCount,_that.updatedAt,_that.items);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ReadingListDto implements ReadingListDto {
  const _ReadingListDto({required this.id, required this.name, required this.description, required this.visibility, required this.itemCount, required this.updatedAt, required  List<ReadingListItemDto> items}): _items = items;
  factory _ReadingListDto.fromJson(Map<String, dynamic> json) => _$ReadingListDtoFromJson(json);

@override final  String id;
@override final  String name;
/// Always a string (`""` when there is none).
@override final  String description;
/// `private` or `public`.
@override final  String visibility;
@override final  int itemCount;
/// An ISO-8601 instant, kept as text so it round-trips.
@override final  String updatedAt;
/// The comics in the stored order.
 final  List<ReadingListItemDto> _items;
/// The comics in the stored order.
@override List<ReadingListItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ReadingListDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingListDtoCopyWith<_ReadingListDto> get copyWith => __$ReadingListDtoCopyWithImpl<_ReadingListDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingListDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingListDto&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,visibility,itemCount,updatedAt,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ReadingListDto(id: $id, name: $name, description: $description, visibility: $visibility, itemCount: $itemCount, updatedAt: $updatedAt, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ReadingListDtoCopyWith<$Res> implements $ReadingListDtoCopyWith<$Res> {
  factory _$ReadingListDtoCopyWith(_ReadingListDto value, $Res Function(_ReadingListDto) _then) = __$ReadingListDtoCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String visibility, int itemCount, String updatedAt, List<ReadingListItemDto> items
});




}
/// @nodoc
class __$ReadingListDtoCopyWithImpl<$Res>
    implements _$ReadingListDtoCopyWith<$Res> {
  __$ReadingListDtoCopyWithImpl(this._self, this._then);

  final _ReadingListDto _self;
  final $Res Function(_ReadingListDto) _then;

/// Create a copy of ReadingListDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? visibility = null,Object? itemCount = null,Object? updatedAt = null,Object? items = null,}) {
  return _then(_ReadingListDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ReadingListItemDto>,
  ));
}


}


/// @nodoc
mixin _$ReadingListItemDto {

 int get id; String get title; ImageDto get thumbnail;
/// Create a copy of ReadingListItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingListItemDtoCopyWith<ReadingListItemDto> get copyWith => _$ReadingListItemDtoCopyWithImpl<ReadingListItemDto>(this as ReadingListItemDto, _$identity);

  /// Serializes this ReadingListItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadingListItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingListItemDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.thumbnail, _this.thumbnail) || other.thumbnail == _this.thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadingListItemDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.thumbnail);
}

@override
String toString() {
  final _this = this as ReadingListItemDto;
  return 'ReadingListItemDto(id: ${_this.id}, title: ${_this.title}, thumbnail: ${_this.thumbnail})';
}


}

/// @nodoc
abstract mixin class $ReadingListItemDtoCopyWith<$Res>  {
  factory $ReadingListItemDtoCopyWith(ReadingListItemDto value, $Res Function(ReadingListItemDto) _then) = _$ReadingListItemDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, ImageDto thumbnail
});


$ImageDtoCopyWith<$Res> get thumbnail;

}
/// @nodoc
class _$ReadingListItemDtoCopyWithImpl<$Res>
    implements $ReadingListItemDtoCopyWith<$Res> {
  _$ReadingListItemDtoCopyWithImpl(this._self, this._then);

  final ReadingListItemDto _self;
  final $Res Function(ReadingListItemDto) _then;

/// Create a copy of ReadingListItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? thumbnail = null,}) {
  return _then(ReadingListItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}
/// Create a copy of ReadingListItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get thumbnail {
  
  return $ImageDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingListItemDto].
extension ReadingListItemDtoPatterns on ReadingListItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingListItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingListItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingListItemDto value)  $default,){
final _that = this;
switch (_that) {
case _ReadingListItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingListItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingListItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  ImageDto thumbnail)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingListItemDto() when $default != null:
return $default(_that.id,_that.title,_that.thumbnail);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  ImageDto thumbnail)  $default,) {final _that = this;
switch (_that) {
case _ReadingListItemDto():
return $default(_that.id,_that.title,_that.thumbnail);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  ImageDto thumbnail)?  $default,) {final _that = this;
switch (_that) {
case _ReadingListItemDto() when $default != null:
return $default(_that.id,_that.title,_that.thumbnail);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ReadingListItemDto implements ReadingListItemDto {
  const _ReadingListItemDto({required this.id, required this.title, required this.thumbnail});
  factory _ReadingListItemDto.fromJson(Map<String, dynamic> json) => _$ReadingListItemDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  ImageDto thumbnail;

/// Create a copy of ReadingListItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingListItemDtoCopyWith<_ReadingListItemDto> get copyWith => __$ReadingListItemDtoCopyWithImpl<_ReadingListItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingListItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingListItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.thumbnail, thumbnail) || other.thumbnail == thumbnail));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,thumbnail);
}

@override
String toString() {
    return 'ReadingListItemDto(id: $id, title: $title, thumbnail: $thumbnail)';
}


}

/// @nodoc
abstract mixin class _$ReadingListItemDtoCopyWith<$Res> implements $ReadingListItemDtoCopyWith<$Res> {
  factory _$ReadingListItemDtoCopyWith(_ReadingListItemDto value, $Res Function(_ReadingListItemDto) _then) = __$ReadingListItemDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, ImageDto thumbnail
});


@override $ImageDtoCopyWith<$Res> get thumbnail;

}
/// @nodoc
class __$ReadingListItemDtoCopyWithImpl<$Res>
    implements _$ReadingListItemDtoCopyWith<$Res> {
  __$ReadingListItemDtoCopyWithImpl(this._self, this._then);

  final _ReadingListItemDto _self;
  final $Res Function(_ReadingListItemDto) _then;

/// Create a copy of ReadingListItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? thumbnail = null,}) {
  return _then(_ReadingListItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,thumbnail: null == thumbnail ? _self.thumbnail : thumbnail // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}

/// Create a copy of ReadingListItemDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get thumbnail {
  
  return $ImageDtoCopyWith<$Res>(_self.thumbnail, (value) {
    return _then(_self.copyWith(thumbnail: value));
  });
}
}


/// @nodoc
mixin _$ImageDto {

 String get path; String get variant;
/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<ImageDto> get copyWith => _$ImageDtoCopyWithImpl<ImageDto>(this as ImageDto, _$identity);

  /// Serializes this ImageDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImageDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImageDto&&(identical(other.path, _this.path) || other.path == _this.path)&&(identical(other.variant, _this.variant) || other.variant == _this.variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImageDto;
  return Object.hash(runtimeType,_this.path,_this.variant);
}

@override
String toString() {
  final _this = this as ImageDto;
  return 'ImageDto(path: ${_this.path}, variant: ${_this.variant})';
}


}

/// @nodoc
abstract mixin class $ImageDtoCopyWith<$Res>  {
  factory $ImageDtoCopyWith(ImageDto value, $Res Function(ImageDto) _then) = _$ImageDtoCopyWithImpl;
@useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class _$ImageDtoCopyWithImpl<$Res>
    implements $ImageDtoCopyWith<$Res> {
  _$ImageDtoCopyWithImpl(this._self, this._then);

  final ImageDto _self;
  final $Res Function(ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? path = null,Object? variant = null,}) {
  return _then(ImageDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ImageDto].
extension ImageDtoPatterns on ImageDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImageDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImageDto value)  $default,){
final _that = this;
switch (_that) {
case _ImageDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImageDto value)?  $default,){
final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String path,  String variant)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.path,_that.variant);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String path,  String variant)  $default,) {final _that = this;
switch (_that) {
case _ImageDto():
return $default(_that.path,_that.variant);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String path,  String variant)?  $default,) {final _that = this;
switch (_that) {
case _ImageDto() when $default != null:
return $default(_that.path,_that.variant);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImageDto implements ImageDto {
  const _ImageDto({required this.path, required this.variant});
  factory _ImageDto.fromJson(Map<String, dynamic> json) => _$ImageDtoFromJson(json);

@override final  String path;
@override final  String variant;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImageDtoCopyWith<_ImageDto> get copyWith => __$ImageDtoCopyWithImpl<_ImageDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImageDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImageDto&&(identical(other.path, path) || other.path == path)&&(identical(other.variant, variant) || other.variant == variant));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,path,variant);
}

@override
String toString() {
    return 'ImageDto(path: $path, variant: $variant)';
}


}

/// @nodoc
abstract mixin class _$ImageDtoCopyWith<$Res> implements $ImageDtoCopyWith<$Res> {
  factory _$ImageDtoCopyWith(_ImageDto value, $Res Function(_ImageDto) _then) = __$ImageDtoCopyWithImpl;
@override @useResult
$Res call({
 String path, String variant
});




}
/// @nodoc
class __$ImageDtoCopyWithImpl<$Res>
    implements _$ImageDtoCopyWith<$Res> {
  __$ImageDtoCopyWithImpl(this._self, this._then);

  final _ImageDto _self;
  final $Res Function(_ImageDto) _then;

/// Create a copy of ImageDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? path = null,Object? variant = null,}) {
  return _then(_ImageDto(
path: null == path ? _self.path : path // ignore: cast_nullable_to_non_nullable
as String,variant: null == variant ? _self.variant : variant // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$CreateReadingListDto {

 String get name; String get description; String get visibility; List<int> get comicIds;
/// Create a copy of CreateReadingListDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateReadingListDtoCopyWith<CreateReadingListDto> get copyWith => _$CreateReadingListDtoCopyWithImpl<CreateReadingListDto>(this as CreateReadingListDto, _$identity);

  /// Serializes this CreateReadingListDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CreateReadingListDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateReadingListDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&const DeepCollectionEquality().equals(other.comicIds, _this.comicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CreateReadingListDto;
  return Object.hash(runtimeType,_this.name,_this.description,_this.visibility,const DeepCollectionEquality().hash(_this.comicIds));
}

@override
String toString() {
  final _this = this as CreateReadingListDto;
  return 'CreateReadingListDto(name: ${_this.name}, description: ${_this.description}, visibility: ${_this.visibility}, comicIds: ${_this.comicIds})';
}


}

/// @nodoc
abstract mixin class $CreateReadingListDtoCopyWith<$Res>  {
  factory $CreateReadingListDtoCopyWith(CreateReadingListDto value, $Res Function(CreateReadingListDto) _then) = _$CreateReadingListDtoCopyWithImpl;
@useResult
$Res call({
 String name, String description, String visibility, List<int> comicIds
});




}
/// @nodoc
class _$CreateReadingListDtoCopyWithImpl<$Res>
    implements $CreateReadingListDtoCopyWith<$Res> {
  _$CreateReadingListDtoCopyWithImpl(this._self, this._then);

  final CreateReadingListDto _self;
  final $Res Function(CreateReadingListDto) _then;

/// Create a copy of CreateReadingListDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? visibility = null,Object? comicIds = null,}) {
  return _then(CreateReadingListDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,comicIds: null == comicIds ? _self.comicIds : comicIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [CreateReadingListDto].
extension CreateReadingListDtoPatterns on CreateReadingListDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreateReadingListDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreateReadingListDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreateReadingListDto value)  $default,){
final _that = this;
switch (_that) {
case _CreateReadingListDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreateReadingListDto value)?  $default,){
final _that = this;
switch (_that) {
case _CreateReadingListDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String visibility,  List<int> comicIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreateReadingListDto() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String visibility,  List<int> comicIds)  $default,) {final _that = this;
switch (_that) {
case _CreateReadingListDto():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String visibility,  List<int> comicIds)?  $default,) {final _that = this;
switch (_that) {
case _CreateReadingListDto() when $default != null:
return $default(_that.name,_that.description,_that.visibility,_that.comicIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CreateReadingListDto implements CreateReadingListDto {
  const _CreateReadingListDto({required this.name, required this.description, required this.visibility, required  List<int> comicIds}): _comicIds = comicIds;
  factory _CreateReadingListDto.fromJson(Map<String, dynamic> json) => _$CreateReadingListDtoFromJson(json);

@override final  String name;
@override final  String description;
@override final  String visibility;
 final  List<int> _comicIds;
@override List<int> get comicIds {
  if (_comicIds is EqualUnmodifiableListView) return _comicIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comicIds);
}


/// Create a copy of CreateReadingListDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateReadingListDtoCopyWith<_CreateReadingListDto> get copyWith => __$CreateReadingListDtoCopyWithImpl<_CreateReadingListDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CreateReadingListDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateReadingListDto&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&const DeepCollectionEquality().equals(other.comicIds, _comicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,visibility,const DeepCollectionEquality().hash(_comicIds));
}

@override
String toString() {
    return 'CreateReadingListDto(name: $name, description: $description, visibility: $visibility, comicIds: $comicIds)';
}


}

/// @nodoc
abstract mixin class _$CreateReadingListDtoCopyWith<$Res> implements $CreateReadingListDtoCopyWith<$Res> {
  factory _$CreateReadingListDtoCopyWith(_CreateReadingListDto value, $Res Function(_CreateReadingListDto) _then) = __$CreateReadingListDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String visibility, List<int> comicIds
});




}
/// @nodoc
class __$CreateReadingListDtoCopyWithImpl<$Res>
    implements _$CreateReadingListDtoCopyWith<$Res> {
  __$CreateReadingListDtoCopyWithImpl(this._self, this._then);

  final _CreateReadingListDto _self;
  final $Res Function(_CreateReadingListDto) _then;

/// Create a copy of CreateReadingListDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? visibility = null,Object? comicIds = null,}) {
  return _then(_CreateReadingListDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,comicIds: null == comicIds ? _self._comicIds : comicIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$ReadingListDetailsDto {

 String get name; String get description; String get visibility;
/// Create a copy of ReadingListDetailsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingListDetailsDtoCopyWith<ReadingListDetailsDto> get copyWith => _$ReadingListDetailsDtoCopyWithImpl<ReadingListDetailsDto>(this as ReadingListDetailsDto, _$identity);

  /// Serializes this ReadingListDetailsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadingListDetailsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingListDetailsDto&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadingListDetailsDto;
  return Object.hash(runtimeType,_this.name,_this.description,_this.visibility);
}

@override
String toString() {
  final _this = this as ReadingListDetailsDto;
  return 'ReadingListDetailsDto(name: ${_this.name}, description: ${_this.description}, visibility: ${_this.visibility})';
}


}

/// @nodoc
abstract mixin class $ReadingListDetailsDtoCopyWith<$Res>  {
  factory $ReadingListDetailsDtoCopyWith(ReadingListDetailsDto value, $Res Function(ReadingListDetailsDto) _then) = _$ReadingListDetailsDtoCopyWithImpl;
@useResult
$Res call({
 String name, String description, String visibility
});




}
/// @nodoc
class _$ReadingListDetailsDtoCopyWithImpl<$Res>
    implements $ReadingListDetailsDtoCopyWith<$Res> {
  _$ReadingListDetailsDtoCopyWithImpl(this._self, this._then);

  final ReadingListDetailsDto _self;
  final $Res Function(ReadingListDetailsDto) _then;

/// Create a copy of ReadingListDetailsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? description = null,Object? visibility = null,}) {
  return _then(ReadingListDetailsDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingListDetailsDto].
extension ReadingListDetailsDtoPatterns on ReadingListDetailsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingListDetailsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingListDetailsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingListDetailsDto value)  $default,){
final _that = this;
switch (_that) {
case _ReadingListDetailsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingListDetailsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingListDetailsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  String description,  String visibility)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingListDetailsDto() when $default != null:
return $default(_that.name,_that.description,_that.visibility);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  String description,  String visibility)  $default,) {final _that = this;
switch (_that) {
case _ReadingListDetailsDto():
return $default(_that.name,_that.description,_that.visibility);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  String description,  String visibility)?  $default,) {final _that = this;
switch (_that) {
case _ReadingListDetailsDto() when $default != null:
return $default(_that.name,_that.description,_that.visibility);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingListDetailsDto implements ReadingListDetailsDto {
  const _ReadingListDetailsDto({required this.name, required this.description, required this.visibility});
  factory _ReadingListDetailsDto.fromJson(Map<String, dynamic> json) => _$ReadingListDetailsDtoFromJson(json);

@override final  String name;
@override final  String description;
@override final  String visibility;

/// Create a copy of ReadingListDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingListDetailsDtoCopyWith<_ReadingListDetailsDto> get copyWith => __$ReadingListDetailsDtoCopyWithImpl<_ReadingListDetailsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingListDetailsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingListDetailsDto&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.visibility, visibility) || other.visibility == visibility));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,description,visibility);
}

@override
String toString() {
    return 'ReadingListDetailsDto(name: $name, description: $description, visibility: $visibility)';
}


}

/// @nodoc
abstract mixin class _$ReadingListDetailsDtoCopyWith<$Res> implements $ReadingListDetailsDtoCopyWith<$Res> {
  factory _$ReadingListDetailsDtoCopyWith(_ReadingListDetailsDto value, $Res Function(_ReadingListDetailsDto) _then) = __$ReadingListDetailsDtoCopyWithImpl;
@override @useResult
$Res call({
 String name, String description, String visibility
});




}
/// @nodoc
class __$ReadingListDetailsDtoCopyWithImpl<$Res>
    implements _$ReadingListDetailsDtoCopyWith<$Res> {
  __$ReadingListDetailsDtoCopyWithImpl(this._self, this._then);

  final _ReadingListDetailsDto _self;
  final $Res Function(_ReadingListDetailsDto) _then;

/// Create a copy of ReadingListDetailsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? description = null,Object? visibility = null,}) {
  return _then(_ReadingListDetailsDto(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$ReadingListItemsDto {

 List<int> get comicIds;
/// Create a copy of ReadingListItemsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingListItemsDtoCopyWith<ReadingListItemsDto> get copyWith => _$ReadingListItemsDtoCopyWithImpl<ReadingListItemsDto>(this as ReadingListItemsDto, _$identity);

  /// Serializes this ReadingListItemsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadingListItemsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingListItemsDto&&const DeepCollectionEquality().equals(other.comicIds, _this.comicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadingListItemsDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.comicIds));
}

@override
String toString() {
  final _this = this as ReadingListItemsDto;
  return 'ReadingListItemsDto(comicIds: ${_this.comicIds})';
}


}

/// @nodoc
abstract mixin class $ReadingListItemsDtoCopyWith<$Res>  {
  factory $ReadingListItemsDtoCopyWith(ReadingListItemsDto value, $Res Function(ReadingListItemsDto) _then) = _$ReadingListItemsDtoCopyWithImpl;
@useResult
$Res call({
 List<int> comicIds
});




}
/// @nodoc
class _$ReadingListItemsDtoCopyWithImpl<$Res>
    implements $ReadingListItemsDtoCopyWith<$Res> {
  _$ReadingListItemsDtoCopyWithImpl(this._self, this._then);

  final ReadingListItemsDto _self;
  final $Res Function(ReadingListItemsDto) _then;

/// Create a copy of ReadingListItemsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? comicIds = null,}) {
  return _then(ReadingListItemsDto(
comicIds: null == comicIds ? _self.comicIds : comicIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}

}


/// Adds pattern-matching-related methods to [ReadingListItemsDto].
extension ReadingListItemsDtoPatterns on ReadingListItemsDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingListItemsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingListItemsDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingListItemsDto value)  $default,){
final _that = this;
switch (_that) {
case _ReadingListItemsDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingListItemsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingListItemsDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<int> comicIds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingListItemsDto() when $default != null:
return $default(_that.comicIds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<int> comicIds)  $default,) {final _that = this;
switch (_that) {
case _ReadingListItemsDto():
return $default(_that.comicIds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<int> comicIds)?  $default,) {final _that = this;
switch (_that) {
case _ReadingListItemsDto() when $default != null:
return $default(_that.comicIds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingListItemsDto implements ReadingListItemsDto {
  const _ReadingListItemsDto({required  List<int> comicIds}): _comicIds = comicIds;
  factory _ReadingListItemsDto.fromJson(Map<String, dynamic> json) => _$ReadingListItemsDtoFromJson(json);

 final  List<int> _comicIds;
@override List<int> get comicIds {
  if (_comicIds is EqualUnmodifiableListView) return _comicIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_comicIds);
}


/// Create a copy of ReadingListItemsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingListItemsDtoCopyWith<_ReadingListItemsDto> get copyWith => __$ReadingListItemsDtoCopyWithImpl<_ReadingListItemsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingListItemsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingListItemsDto&&const DeepCollectionEquality().equals(other.comicIds, _comicIds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_comicIds));
}

@override
String toString() {
    return 'ReadingListItemsDto(comicIds: $comicIds)';
}


}

/// @nodoc
abstract mixin class _$ReadingListItemsDtoCopyWith<$Res> implements $ReadingListItemsDtoCopyWith<$Res> {
  factory _$ReadingListItemsDtoCopyWith(_ReadingListItemsDto value, $Res Function(_ReadingListItemsDto) _then) = __$ReadingListItemsDtoCopyWithImpl;
@override @useResult
$Res call({
 List<int> comicIds
});




}
/// @nodoc
class __$ReadingListItemsDtoCopyWithImpl<$Res>
    implements _$ReadingListItemsDtoCopyWith<$Res> {
  __$ReadingListItemsDtoCopyWithImpl(this._self, this._then);

  final _ReadingListItemsDto _self;
  final $Res Function(_ReadingListItemsDto) _then;

/// Create a copy of ReadingListItemsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? comicIds = null,}) {
  return _then(_ReadingListItemsDto(
comicIds: null == comicIds ? _self._comicIds : comicIds // ignore: cast_nullable_to_non_nullable
as List<int>,
  ));
}


}


/// @nodoc
mixin _$ComicHitDto {

 int get id; String get title; int get issueNumber; int get seriesId;/// A `YYYY-MM-DD` day, kept as text so it round-trips.
 String get releaseDate; ImageDto get cover;
/// Create a copy of ComicHitDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicHitDtoCopyWith<ComicHitDto> get copyWith => _$ComicHitDtoCopyWithImpl<ComicHitDto>(this as ComicHitDto, _$identity);

  /// Serializes this ComicHitDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ComicHitDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicHitDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.issueNumber, _this.issueNumber) || other.issueNumber == _this.issueNumber)&&(identical(other.seriesId, _this.seriesId) || other.seriesId == _this.seriesId)&&(identical(other.releaseDate, _this.releaseDate) || other.releaseDate == _this.releaseDate)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ComicHitDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.issueNumber,_this.seriesId,_this.releaseDate,_this.cover);
}

@override
String toString() {
  final _this = this as ComicHitDto;
  return 'ComicHitDto(id: ${_this.id}, title: ${_this.title}, issueNumber: ${_this.issueNumber}, seriesId: ${_this.seriesId}, releaseDate: ${_this.releaseDate}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $ComicHitDtoCopyWith<$Res>  {
  factory $ComicHitDtoCopyWith(ComicHitDto value, $Res Function(ComicHitDto) _then) = _$ComicHitDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ImageDto cover
});


$ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class _$ComicHitDtoCopyWithImpl<$Res>
    implements $ComicHitDtoCopyWith<$Res> {
  _$ComicHitDtoCopyWithImpl(this._self, this._then);

  final ComicHitDto _self;
  final $Res Function(ComicHitDto) _then;

/// Create a copy of ComicHitDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,}) {
  return _then(ComicHitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}
/// Create a copy of ComicHitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}


/// Adds pattern-matching-related methods to [ComicHitDto].
extension ComicHitDtoPatterns on ComicHitDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicHitDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicHitDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicHitDto value)  $default,){
final _that = this;
switch (_that) {
case _ComicHitDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicHitDto value)?  $default,){
final _that = this;
switch (_that) {
case _ComicHitDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ComicHitDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover)  $default,) {final _that = this;
switch (_that) {
case _ComicHitDto():
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  int issueNumber,  int seriesId,  String releaseDate,  ImageDto cover)?  $default,) {final _that = this;
switch (_that) {
case _ComicHitDto() when $default != null:
return $default(_that.id,_that.title,_that.issueNumber,_that.seriesId,_that.releaseDate,_that.cover);case _:
  return null;

}
}

}

/// @nodoc

@JsonSerializable(explicitToJson: true)
class _ComicHitDto implements ComicHitDto {
  const _ComicHitDto({required this.id, required this.title, required this.issueNumber, required this.seriesId, required this.releaseDate, required this.cover});
  factory _ComicHitDto.fromJson(Map<String, dynamic> json) => _$ComicHitDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  int issueNumber;
@override final  int seriesId;
/// A `YYYY-MM-DD` day, kept as text so it round-trips.
@override final  String releaseDate;
@override final  ImageDto cover;

/// Create a copy of ComicHitDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicHitDtoCopyWith<_ComicHitDto> get copyWith => __$ComicHitDtoCopyWithImpl<_ComicHitDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ComicHitDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicHitDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.issueNumber, issueNumber) || other.issueNumber == issueNumber)&&(identical(other.seriesId, seriesId) || other.seriesId == seriesId)&&(identical(other.releaseDate, releaseDate) || other.releaseDate == releaseDate)&&(identical(other.cover, cover) || other.cover == cover));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,issueNumber,seriesId,releaseDate,cover);
}

@override
String toString() {
    return 'ComicHitDto(id: $id, title: $title, issueNumber: $issueNumber, seriesId: $seriesId, releaseDate: $releaseDate, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$ComicHitDtoCopyWith<$Res> implements $ComicHitDtoCopyWith<$Res> {
  factory _$ComicHitDtoCopyWith(_ComicHitDto value, $Res Function(_ComicHitDto) _then) = __$ComicHitDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, int issueNumber, int seriesId, String releaseDate, ImageDto cover
});


@override $ImageDtoCopyWith<$Res> get cover;

}
/// @nodoc
class __$ComicHitDtoCopyWithImpl<$Res>
    implements _$ComicHitDtoCopyWith<$Res> {
  __$ComicHitDtoCopyWithImpl(this._self, this._then);

  final _ComicHitDto _self;
  final $Res Function(_ComicHitDto) _then;

/// Create a copy of ComicHitDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? issueNumber = null,Object? seriesId = null,Object? releaseDate = null,Object? cover = null,}) {
  return _then(_ComicHitDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,issueNumber: null == issueNumber ? _self.issueNumber : issueNumber // ignore: cast_nullable_to_non_nullable
as int,seriesId: null == seriesId ? _self.seriesId : seriesId // ignore: cast_nullable_to_non_nullable
as int,releaseDate: null == releaseDate ? _self.releaseDate : releaseDate // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ImageDto,
  ));
}

/// Create a copy of ComicHitDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ImageDtoCopyWith<$Res> get cover {
  
  return $ImageDtoCopyWith<$Res>(_self.cover, (value) {
    return _then(_self.copyWith(cover: value));
  });
}
}

// dart format on
