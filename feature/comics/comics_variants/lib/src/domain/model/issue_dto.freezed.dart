// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'issue_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$IssueDto {

 int get id; String get title; String get format; int get pages; int get year; int get variantCovers;
/// Create a copy of IssueDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$IssueDtoCopyWith<IssueDto> get copyWith => _$IssueDtoCopyWithImpl<IssueDto>(this as IssueDto, _$identity);

  /// Serializes this IssueDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as IssueDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is IssueDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.format, _this.format) || other.format == _this.format)&&(identical(other.pages, _this.pages) || other.pages == _this.pages)&&(identical(other.year, _this.year) || other.year == _this.year)&&(identical(other.variantCovers, _this.variantCovers) || other.variantCovers == _this.variantCovers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as IssueDto;
  return Object.hash(runtimeType,_this.id,_this.title,_this.format,_this.pages,_this.year,_this.variantCovers);
}

@override
String toString() {
  final _this = this as IssueDto;
  return 'IssueDto(id: ${_this.id}, title: ${_this.title}, format: ${_this.format}, pages: ${_this.pages}, year: ${_this.year}, variantCovers: ${_this.variantCovers})';
}


}

/// @nodoc
abstract mixin class $IssueDtoCopyWith<$Res>  {
  factory $IssueDtoCopyWith(IssueDto value, $Res Function(IssueDto) _then) = _$IssueDtoCopyWithImpl;
@useResult
$Res call({
 int id, String title, String format, int pages, int year, int variantCovers
});




}
/// @nodoc
class _$IssueDtoCopyWithImpl<$Res>
    implements $IssueDtoCopyWith<$Res> {
  _$IssueDtoCopyWithImpl(this._self, this._then);

  final IssueDto _self;
  final $Res Function(IssueDto) _then;

/// Create a copy of IssueDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? format = null,Object? pages = null,Object? year = null,Object? variantCovers = null,}) {
  return _then(IssueDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,variantCovers: null == variantCovers ? _self.variantCovers : variantCovers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [IssueDto].
extension IssueDtoPatterns on IssueDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _IssueDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _IssueDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _IssueDto value)  $default,){
final _that = this;
switch (_that) {
case _IssueDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _IssueDto value)?  $default,){
final _that = this;
switch (_that) {
case _IssueDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  String format,  int pages,  int year,  int variantCovers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _IssueDto() when $default != null:
return $default(_that.id,_that.title,_that.format,_that.pages,_that.year,_that.variantCovers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  String format,  int pages,  int year,  int variantCovers)  $default,) {final _that = this;
switch (_that) {
case _IssueDto():
return $default(_that.id,_that.title,_that.format,_that.pages,_that.year,_that.variantCovers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  String format,  int pages,  int year,  int variantCovers)?  $default,) {final _that = this;
switch (_that) {
case _IssueDto() when $default != null:
return $default(_that.id,_that.title,_that.format,_that.pages,_that.year,_that.variantCovers);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _IssueDto implements IssueDto {
  const _IssueDto({required this.id, required this.title, required this.format, required this.pages, required this.year, required this.variantCovers});
  factory _IssueDto.fromJson(Map<String, dynamic> json) => _$IssueDtoFromJson(json);

@override final  int id;
@override final  String title;
@override final  String format;
@override final  int pages;
@override final  int year;
@override final  int variantCovers;

/// Create a copy of IssueDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$IssueDtoCopyWith<_IssueDto> get copyWith => __$IssueDtoCopyWithImpl<_IssueDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$IssueDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _IssueDto&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.format, format) || other.format == format)&&(identical(other.pages, pages) || other.pages == pages)&&(identical(other.year, year) || other.year == year)&&(identical(other.variantCovers, variantCovers) || other.variantCovers == variantCovers));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,format,pages,year,variantCovers);
}

@override
String toString() {
    return 'IssueDto(id: $id, title: $title, format: $format, pages: $pages, year: $year, variantCovers: $variantCovers)';
}


}

/// @nodoc
abstract mixin class _$IssueDtoCopyWith<$Res> implements $IssueDtoCopyWith<$Res> {
  factory _$IssueDtoCopyWith(_IssueDto value, $Res Function(_IssueDto) _then) = __$IssueDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, String format, int pages, int year, int variantCovers
});




}
/// @nodoc
class __$IssueDtoCopyWithImpl<$Res>
    implements _$IssueDtoCopyWith<$Res> {
  __$IssueDtoCopyWithImpl(this._self, this._then);

  final _IssueDto _self;
  final $Res Function(_IssueDto) _then;

/// Create a copy of IssueDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? format = null,Object? pages = null,Object? year = null,Object? variantCovers = null,}) {
  return _then(_IssueDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,format: null == format ? _self.format : format // ignore: cast_nullable_to_non_nullable
as String,pages: null == pages ? _self.pages : pages // ignore: cast_nullable_to_non_nullable
as int,year: null == year ? _self.year : year // ignore: cast_nullable_to_non_nullable
as int,variantCovers: null == variantCovers ? _self.variantCovers : variantCovers // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$FavouriteDto {

 String get kind; String get id; bool get favourite;
/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FavouriteDtoCopyWith<FavouriteDto> get copyWith => _$FavouriteDtoCopyWithImpl<FavouriteDto>(this as FavouriteDto, _$identity);

  /// Serializes this FavouriteDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FavouriteDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FavouriteDto&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.favourite, _this.favourite) || other.favourite == _this.favourite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FavouriteDto;
  return Object.hash(runtimeType,_this.kind,_this.id,_this.favourite);
}

@override
String toString() {
  final _this = this as FavouriteDto;
  return 'FavouriteDto(kind: ${_this.kind}, id: ${_this.id}, favourite: ${_this.favourite})';
}


}

/// @nodoc
abstract mixin class $FavouriteDtoCopyWith<$Res>  {
  factory $FavouriteDtoCopyWith(FavouriteDto value, $Res Function(FavouriteDto) _then) = _$FavouriteDtoCopyWithImpl;
@useResult
$Res call({
 String kind, String id, bool favourite
});




}
/// @nodoc
class _$FavouriteDtoCopyWithImpl<$Res>
    implements $FavouriteDtoCopyWith<$Res> {
  _$FavouriteDtoCopyWithImpl(this._self, this._then);

  final FavouriteDto _self;
  final $Res Function(FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? id = null,Object? favourite = null,}) {
  return _then(FavouriteDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [FavouriteDto].
extension FavouriteDtoPatterns on FavouriteDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FavouriteDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FavouriteDto value)  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FavouriteDto value)?  $default,){
final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String kind,  String id,  bool favourite)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.kind,_that.id,_that.favourite);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String kind,  String id,  bool favourite)  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto():
return $default(_that.kind,_that.id,_that.favourite);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String kind,  String id,  bool favourite)?  $default,) {final _that = this;
switch (_that) {
case _FavouriteDto() when $default != null:
return $default(_that.kind,_that.id,_that.favourite);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FavouriteDto implements FavouriteDto {
  const _FavouriteDto({required this.kind, required this.id, required this.favourite});
  factory _FavouriteDto.fromJson(Map<String, dynamic> json) => _$FavouriteDtoFromJson(json);

@override final  String kind;
@override final  String id;
@override final  bool favourite;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FavouriteDtoCopyWith<_FavouriteDto> get copyWith => __$FavouriteDtoCopyWithImpl<_FavouriteDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FavouriteDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FavouriteDto&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.id, id) || other.id == id)&&(identical(other.favourite, favourite) || other.favourite == favourite));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,kind,id,favourite);
}

@override
String toString() {
    return 'FavouriteDto(kind: $kind, id: $id, favourite: $favourite)';
}


}

/// @nodoc
abstract mixin class _$FavouriteDtoCopyWith<$Res> implements $FavouriteDtoCopyWith<$Res> {
  factory _$FavouriteDtoCopyWith(_FavouriteDto value, $Res Function(_FavouriteDto) _then) = __$FavouriteDtoCopyWithImpl;
@override @useResult
$Res call({
 String kind, String id, bool favourite
});




}
/// @nodoc
class __$FavouriteDtoCopyWithImpl<$Res>
    implements _$FavouriteDtoCopyWith<$Res> {
  __$FavouriteDtoCopyWithImpl(this._self, this._then);

  final _FavouriteDto _self;
  final $Res Function(_FavouriteDto) _then;

/// Create a copy of FavouriteDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? id = null,Object? favourite = null,}) {
  return _then(_FavouriteDto(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,favourite: null == favourite ? _self.favourite : favourite // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
