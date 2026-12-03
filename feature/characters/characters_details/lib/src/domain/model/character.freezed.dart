// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'character.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Character {

 CharacterId get id; String get name;/// Other names the character goes by; none for some.
 List<String> get aliases;/// The biography.
 String get bio; ApiImage get portrait; String get origin;/// The team the character belongs to; empty when none.
 String get team; int get firstAppearanceYear; List<String> get powers;/// Every [StatKind], in its declaration order, whatever the wire's key
/// order.
 List<CharacterStat> get stats;
/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterCopyWith<Character> get copyWith => _$CharacterCopyWithImpl<Character>(this as Character, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Character;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Character&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.aliases, _this.aliases)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.portrait, _this.portrait) || other.portrait == _this.portrait)&&(identical(other.origin, _this.origin) || other.origin == _this.origin)&&(identical(other.team, _this.team) || other.team == _this.team)&&(identical(other.firstAppearanceYear, _this.firstAppearanceYear) || other.firstAppearanceYear == _this.firstAppearanceYear)&&const DeepCollectionEquality().equals(other.powers, _this.powers)&&const DeepCollectionEquality().equals(other.stats, _this.stats));
}


@override
int get hashCode {
  final _this = this as Character;
  return Object.hash(runtimeType,_this.id,_this.name,const DeepCollectionEquality().hash(_this.aliases),_this.bio,_this.portrait,_this.origin,_this.team,_this.firstAppearanceYear,const DeepCollectionEquality().hash(_this.powers),const DeepCollectionEquality().hash(_this.stats));
}

@override
String toString() {
  final _this = this as Character;
  return 'Character(id: ${_this.id}, name: ${_this.name}, aliases: ${_this.aliases}, bio: ${_this.bio}, portrait: ${_this.portrait}, origin: ${_this.origin}, team: ${_this.team}, firstAppearanceYear: ${_this.firstAppearanceYear}, powers: ${_this.powers}, stats: ${_this.stats})';
}


}

/// @nodoc
abstract mixin class $CharacterCopyWith<$Res>  {
  factory $CharacterCopyWith(Character value, $Res Function(Character) _then) = _$CharacterCopyWithImpl;
@useResult
$Res call({
 CharacterId id, String name, List<String> aliases, String bio, ApiImage portrait, String origin, String team, int firstAppearanceYear, List<String> powers, List<CharacterStat> stats
});




}
/// @nodoc
class _$CharacterCopyWithImpl<$Res>
    implements $CharacterCopyWith<$Res> {
  _$CharacterCopyWithImpl(this._self, this._then);

  final Character _self;
  final $Res Function(Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? bio = null,Object? portrait = null,Object? origin = null,Object? team = null,Object? firstAppearanceYear = null,Object? powers = null,Object? stats = null,}) {
  return _then(Character(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CharacterId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self.aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,portrait: null == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as ApiImage,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,firstAppearanceYear: null == firstAppearanceYear ? _self.firstAppearanceYear : firstAppearanceYear // ignore: cast_nullable_to_non_nullable
as int,powers: null == powers ? _self.powers : powers // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self.stats : stats // ignore: cast_nullable_to_non_nullable
as List<CharacterStat>,
  ));
}

}


/// Adds pattern-matching-related methods to [Character].
extension CharacterPatterns on Character {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Character value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Character value)  $default,){
final _that = this;
switch (_that) {
case _Character():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Character value)?  $default,){
final _that = this;
switch (_that) {
case _Character() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CharacterId id,  String name,  List<String> aliases,  String bio,  ApiImage portrait,  String origin,  String team,  int firstAppearanceYear,  List<String> powers,  List<CharacterStat> stats)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.bio,_that.portrait,_that.origin,_that.team,_that.firstAppearanceYear,_that.powers,_that.stats);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CharacterId id,  String name,  List<String> aliases,  String bio,  ApiImage portrait,  String origin,  String team,  int firstAppearanceYear,  List<String> powers,  List<CharacterStat> stats)  $default,) {final _that = this;
switch (_that) {
case _Character():
return $default(_that.id,_that.name,_that.aliases,_that.bio,_that.portrait,_that.origin,_that.team,_that.firstAppearanceYear,_that.powers,_that.stats);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CharacterId id,  String name,  List<String> aliases,  String bio,  ApiImage portrait,  String origin,  String team,  int firstAppearanceYear,  List<String> powers,  List<CharacterStat> stats)?  $default,) {final _that = this;
switch (_that) {
case _Character() when $default != null:
return $default(_that.id,_that.name,_that.aliases,_that.bio,_that.portrait,_that.origin,_that.team,_that.firstAppearanceYear,_that.powers,_that.stats);case _:
  return null;

}
}

}

/// @nodoc


class _Character implements Character {
  const _Character({required this.id, required this.name, required  List<String> aliases, required this.bio, required this.portrait, required this.origin, required this.team, required this.firstAppearanceYear, required  List<String> powers, required  List<CharacterStat> stats}): _aliases = aliases,_powers = powers,_stats = stats;
  

@override final  CharacterId id;
@override final  String name;
/// Other names the character goes by; none for some.
 final  List<String> _aliases;
/// Other names the character goes by; none for some.
@override List<String> get aliases {
  if (_aliases is EqualUnmodifiableListView) return _aliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_aliases);
}

/// The biography.
@override final  String bio;
@override final  ApiImage portrait;
@override final  String origin;
/// The team the character belongs to; empty when none.
@override final  String team;
@override final  int firstAppearanceYear;
 final  List<String> _powers;
@override List<String> get powers {
  if (_powers is EqualUnmodifiableListView) return _powers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_powers);
}

/// Every [StatKind], in its declaration order, whatever the wire's key
/// order.
 final  List<CharacterStat> _stats;
/// Every [StatKind], in its declaration order, whatever the wire's key
/// order.
@override List<CharacterStat> get stats {
  if (_stats is EqualUnmodifiableListView) return _stats;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stats);
}


/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterCopyWith<_Character> get copyWith => __$CharacterCopyWithImpl<_Character>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Character&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.aliases, _aliases)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.portrait, portrait) || other.portrait == portrait)&&(identical(other.origin, origin) || other.origin == origin)&&(identical(other.team, team) || other.team == team)&&(identical(other.firstAppearanceYear, firstAppearanceYear) || other.firstAppearanceYear == firstAppearanceYear)&&const DeepCollectionEquality().equals(other.powers, _powers)&&const DeepCollectionEquality().equals(other.stats, _stats));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,const DeepCollectionEquality().hash(_aliases),bio,portrait,origin,team,firstAppearanceYear,const DeepCollectionEquality().hash(_powers),const DeepCollectionEquality().hash(_stats));
}

@override
String toString() {
    return 'Character(id: $id, name: $name, aliases: $aliases, bio: $bio, portrait: $portrait, origin: $origin, team: $team, firstAppearanceYear: $firstAppearanceYear, powers: $powers, stats: $stats)';
}


}

/// @nodoc
abstract mixin class _$CharacterCopyWith<$Res> implements $CharacterCopyWith<$Res> {
  factory _$CharacterCopyWith(_Character value, $Res Function(_Character) _then) = __$CharacterCopyWithImpl;
@override @useResult
$Res call({
 CharacterId id, String name, List<String> aliases, String bio, ApiImage portrait, String origin, String team, int firstAppearanceYear, List<String> powers, List<CharacterStat> stats
});




}
/// @nodoc
class __$CharacterCopyWithImpl<$Res>
    implements _$CharacterCopyWith<$Res> {
  __$CharacterCopyWithImpl(this._self, this._then);

  final _Character _self;
  final $Res Function(_Character) _then;

/// Create a copy of Character
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? aliases = null,Object? bio = null,Object? portrait = null,Object? origin = null,Object? team = null,Object? firstAppearanceYear = null,Object? powers = null,Object? stats = null,}) {
  return _then(_Character(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as CharacterId,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,aliases: null == aliases ? _self._aliases : aliases // ignore: cast_nullable_to_non_nullable
as List<String>,bio: null == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String,portrait: null == portrait ? _self.portrait : portrait // ignore: cast_nullable_to_non_nullable
as ApiImage,origin: null == origin ? _self.origin : origin // ignore: cast_nullable_to_non_nullable
as String,team: null == team ? _self.team : team // ignore: cast_nullable_to_non_nullable
as String,firstAppearanceYear: null == firstAppearanceYear ? _self.firstAppearanceYear : firstAppearanceYear // ignore: cast_nullable_to_non_nullable
as int,powers: null == powers ? _self._powers : powers // ignore: cast_nullable_to_non_nullable
as List<String>,stats: null == stats ? _self._stats : stats // ignore: cast_nullable_to_non_nullable
as List<CharacterStat>,
  ));
}


}

/// @nodoc
mixin _$CharacterStat {

 StatKind get kind; int get value;
/// Create a copy of CharacterStat
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CharacterStatCopyWith<CharacterStat> get copyWith => _$CharacterStatCopyWithImpl<CharacterStat>(this as CharacterStat, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CharacterStat;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CharacterStat&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.value, _this.value) || other.value == _this.value));
}


@override
int get hashCode {
  final _this = this as CharacterStat;
  return Object.hash(runtimeType,_this.kind,_this.value);
}

@override
String toString() {
  final _this = this as CharacterStat;
  return 'CharacterStat(kind: ${_this.kind}, value: ${_this.value})';
}


}

/// @nodoc
abstract mixin class $CharacterStatCopyWith<$Res>  {
  factory $CharacterStatCopyWith(CharacterStat value, $Res Function(CharacterStat) _then) = _$CharacterStatCopyWithImpl;
@useResult
$Res call({
 StatKind kind, int value
});




}
/// @nodoc
class _$CharacterStatCopyWithImpl<$Res>
    implements $CharacterStatCopyWith<$Res> {
  _$CharacterStatCopyWithImpl(this._self, this._then);

  final CharacterStat _self;
  final $Res Function(CharacterStat) _then;

/// Create a copy of CharacterStat
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,Object? value = null,}) {
  return _then(CharacterStat(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StatKind,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [CharacterStat].
extension CharacterStatPatterns on CharacterStat {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CharacterStat value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CharacterStat() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CharacterStat value)  $default,){
final _that = this;
switch (_that) {
case _CharacterStat():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CharacterStat value)?  $default,){
final _that = this;
switch (_that) {
case _CharacterStat() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( StatKind kind,  int value)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CharacterStat() when $default != null:
return $default(_that.kind,_that.value);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( StatKind kind,  int value)  $default,) {final _that = this;
switch (_that) {
case _CharacterStat():
return $default(_that.kind,_that.value);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( StatKind kind,  int value)?  $default,) {final _that = this;
switch (_that) {
case _CharacterStat() when $default != null:
return $default(_that.kind,_that.value);case _:
  return null;

}
}

}

/// @nodoc


class _CharacterStat implements CharacterStat {
  const _CharacterStat({required this.kind, required this.value});
  

@override final  StatKind kind;
@override final  int value;

/// Create a copy of CharacterStat
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CharacterStatCopyWith<_CharacterStat> get copyWith => __$CharacterStatCopyWithImpl<_CharacterStat>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CharacterStat&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.value, value) || other.value == value));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind,value);
}

@override
String toString() {
    return 'CharacterStat(kind: $kind, value: $value)';
}


}

/// @nodoc
abstract mixin class _$CharacterStatCopyWith<$Res> implements $CharacterStatCopyWith<$Res> {
  factory _$CharacterStatCopyWith(_CharacterStat value, $Res Function(_CharacterStat) _then) = __$CharacterStatCopyWithImpl;
@override @useResult
$Res call({
 StatKind kind, int value
});




}
/// @nodoc
class __$CharacterStatCopyWithImpl<$Res>
    implements _$CharacterStatCopyWith<$Res> {
  __$CharacterStatCopyWithImpl(this._self, this._then);

  final _CharacterStat _self;
  final $Res Function(_CharacterStat) _then;

/// Create a copy of CharacterStat
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,Object? value = null,}) {
  return _then(_CharacterStat(
kind: null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as StatKind,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$ComicSummary {

 ComicId get id; String get title; ApiImage get cover;
/// Create a copy of ComicSummary
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ComicSummaryCopyWith<ComicSummary> get copyWith => _$ComicSummaryCopyWithImpl<ComicSummary>(this as ComicSummary, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ComicSummary;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ComicSummary&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.cover, _this.cover) || other.cover == _this.cover));
}


@override
int get hashCode {
  final _this = this as ComicSummary;
  return Object.hash(runtimeType,_this.id,_this.title,_this.cover);
}

@override
String toString() {
  final _this = this as ComicSummary;
  return 'ComicSummary(id: ${_this.id}, title: ${_this.title}, cover: ${_this.cover})';
}


}

/// @nodoc
abstract mixin class $ComicSummaryCopyWith<$Res>  {
  factory $ComicSummaryCopyWith(ComicSummary value, $Res Function(ComicSummary) _then) = _$ComicSummaryCopyWithImpl;
@useResult
$Res call({
 ComicId id, String title, ApiImage cover
});




}
/// @nodoc
class _$ComicSummaryCopyWithImpl<$Res>
    implements $ComicSummaryCopyWith<$Res> {
  _$ComicSummaryCopyWithImpl(this._self, this._then);

  final ComicSummary _self;
  final $Res Function(ComicSummary) _then;

/// Create a copy of ComicSummary
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? cover = null,}) {
  return _then(ComicSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}

}


/// Adds pattern-matching-related methods to [ComicSummary].
extension ComicSummaryPatterns on ComicSummary {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ComicSummary value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ComicSummary() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ComicSummary value)  $default,){
final _that = this;
switch (_that) {
case _ComicSummary():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ComicSummary value)?  $default,){
final _that = this;
switch (_that) {
case _ComicSummary() when $default != null:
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
case _ComicSummary() when $default != null:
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
case _ComicSummary():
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
case _ComicSummary() when $default != null:
return $default(_that.id,_that.title,_that.cover);case _:
  return null;

}
}

}

/// @nodoc


class _ComicSummary implements ComicSummary {
  const _ComicSummary({required this.id, required this.title, required this.cover});
  

@override final  ComicId id;
@override final  String title;
@override final  ApiImage cover;

/// Create a copy of ComicSummary
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ComicSummaryCopyWith<_ComicSummary> get copyWith => __$ComicSummaryCopyWithImpl<_ComicSummary>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ComicSummary&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.cover, cover) || other.cover == cover));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,cover);
}

@override
String toString() {
    return 'ComicSummary(id: $id, title: $title, cover: $cover)';
}


}

/// @nodoc
abstract mixin class _$ComicSummaryCopyWith<$Res> implements $ComicSummaryCopyWith<$Res> {
  factory _$ComicSummaryCopyWith(_ComicSummary value, $Res Function(_ComicSummary) _then) = __$ComicSummaryCopyWithImpl;
@override @useResult
$Res call({
 ComicId id, String title, ApiImage cover
});




}
/// @nodoc
class __$ComicSummaryCopyWithImpl<$Res>
    implements _$ComicSummaryCopyWith<$Res> {
  __$ComicSummaryCopyWithImpl(this._self, this._then);

  final _ComicSummary _self;
  final $Res Function(_ComicSummary) _then;

/// Create a copy of ComicSummary
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? cover = null,}) {
  return _then(_ComicSummary(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as ComicId,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,cover: null == cover ? _self.cover : cover // ignore: cast_nullable_to_non_nullable
as ApiImage,
  ));
}


}

// dart format on
