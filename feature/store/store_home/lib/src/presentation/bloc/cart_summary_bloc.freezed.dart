// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_summary_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartSummaryState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CartSummaryState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartSummaryState()';
}


}




/// Adds pattern-matching-related methods to [CartSummaryState].
extension CartSummaryStatePatterns on CartSummaryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Loading value)?  loading,TResult Function( _Ready value)?  ready,TResult Function( _Empty value)?  empty,TResult Function( _Failure value)?  failure,TResult Function( _SignedOut value)?  signedOut,TResult Function( _SigningIn value)?  signingIn,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _Empty() when empty != null:
return empty(_that);case _Failure() when failure != null:
return failure(_that);case _SignedOut() when signedOut != null:
return signedOut(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Loading value)  loading,required TResult Function( _Ready value)  ready,required TResult Function( _Empty value)  empty,required TResult Function( _Failure value)  failure,required TResult Function( _SignedOut value)  signedOut,required TResult Function( _SigningIn value)  signingIn,}){
final _that = this;
switch (_that) {
case _Loading():
return loading(_that);case _Ready():
return ready(_that);case _Empty():
return empty(_that);case _Failure():
return failure(_that);case _SignedOut():
return signedOut(_that);case _SigningIn():
return signingIn(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Loading value)?  loading,TResult? Function( _Ready value)?  ready,TResult? Function( _Empty value)?  empty,TResult? Function( _Failure value)?  failure,TResult? Function( _SignedOut value)?  signedOut,TResult? Function( _SigningIn value)?  signingIn,}){
final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading(_that);case _Ready() when ready != null:
return ready(_that);case _Empty() when empty != null:
return empty(_that);case _Failure() when failure != null:
return failure(_that);case _SignedOut() when signedOut != null:
return signedOut(_that);case _SigningIn() when signingIn != null:
return signingIn(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( CartSummary cart)?  ready,TResult Function()?  empty,TResult Function( ApiFailure error,  StackTrace? stackTrace)?  failure,TResult Function()?  signedOut,TResult Function()?  signingIn,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.cart);case _Empty() when empty != null:
return empty();case _Failure() when failure != null:
return failure(_that.error,_that.stackTrace);case _SignedOut() when signedOut != null:
return signedOut();case _SigningIn() when signingIn != null:
return signingIn();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( CartSummary cart)  ready,required TResult Function()  empty,required TResult Function( ApiFailure error,  StackTrace? stackTrace)  failure,required TResult Function()  signedOut,required TResult Function()  signingIn,}) {final _that = this;
switch (_that) {
case _Loading():
return loading();case _Ready():
return ready(_that.cart);case _Empty():
return empty();case _Failure():
return failure(_that.error,_that.stackTrace);case _SignedOut():
return signedOut();case _SigningIn():
return signingIn();}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( CartSummary cart)?  ready,TResult? Function()?  empty,TResult? Function( ApiFailure error,  StackTrace? stackTrace)?  failure,TResult? Function()?  signedOut,TResult? Function()?  signingIn,}) {final _that = this;
switch (_that) {
case _Loading() when loading != null:
return loading();case _Ready() when ready != null:
return ready(_that.cart);case _Empty() when empty != null:
return empty();case _Failure() when failure != null:
return failure(_that.error,_that.stackTrace);case _SignedOut() when signedOut != null:
return signedOut();case _SigningIn() when signingIn != null:
return signingIn();case _:
  return null;

}
}

}

/// @nodoc


class _Loading implements CartSummaryState {
  const _Loading();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartSummaryState.loading()';
}


}




/// @nodoc


class _Ready implements CartSummaryState {
  const _Ready(this.cart);
  

 final  CartSummary cart;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Ready&&(identical(other.cart, cart) || other.cart == cart));
}


@override
int get hashCode {
    return Object.hash(runtimeType,cart);
}

@override
String toString() {
    return 'CartSummaryState.ready(cart: $cart)';
}


}




/// @nodoc


class _Empty implements CartSummaryState {
  const _Empty();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Empty);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartSummaryState.empty()';
}


}




/// @nodoc


class _Failure implements CartSummaryState, McFailureState {
  const _Failure(this.error, {this.stackTrace});
  

 final  ApiFailure error;
 final  StackTrace? stackTrace;




@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Failure&&(identical(other.error, error) || other.error == error)&&(identical(other.stackTrace, stackTrace) || other.stackTrace == stackTrace));
}


@override
int get hashCode {
    return Object.hash(runtimeType,error,stackTrace);
}

@override
String toString() {
    return 'CartSummaryState.failure(error: $error, stackTrace: $stackTrace)';
}


}




/// @nodoc


class _SignedOut implements CartSummaryState {
  const _SignedOut();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignedOut);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartSummaryState.signedOut()';
}


}




/// @nodoc


class _SigningIn implements CartSummaryState {
  const _SigningIn();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SigningIn);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'CartSummaryState.signingIn()';
}


}




// dart format on
