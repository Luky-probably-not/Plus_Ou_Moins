// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'GameState.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Gamestate {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Gamestate);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Gamestate()';
}


}

/// @nodoc
class $GamestateCopyWith<$Res>  {
$GamestateCopyWith(Gamestate _, $Res Function(Gamestate) __);
}


/// Adds pattern-matching-related methods to [Gamestate].
extension GamestatePatterns on Gamestate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Loading value)?  loading,TResult Function( Error value)?  error,TResult Function( Playing value)?  playing,TResult Function( GameOver value)?  gameOver,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading(_that);case Error() when error != null:
return error(_that);case Playing() when playing != null:
return playing(_that);case GameOver() when gameOver != null:
return gameOver(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Loading value)  loading,required TResult Function( Error value)  error,required TResult Function( Playing value)  playing,required TResult Function( GameOver value)  gameOver,}){
final _that = this;
switch (_that) {
case Loading():
return loading(_that);case Error():
return error(_that);case Playing():
return playing(_that);case GameOver():
return gameOver(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Loading value)?  loading,TResult? Function( Error value)?  error,TResult? Function( Playing value)?  playing,TResult? Function( GameOver value)?  gameOver,}){
final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading(_that);case Error() when error != null:
return error(_that);case Playing() when playing != null:
return playing(_that);case GameOver() when gameOver != null:
return gameOver(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  loading,TResult Function( String message)?  error,TResult Function( Product visibleProduct,  Product guessingProduct,  int score,  List<Product> remainingProduct,  int bestScore,  SharedPreferences prefs)?  playing,TResult Function( int score,  SharedPreferences prefs)?  gameOver,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading();case Error() when error != null:
return error(_that.message);case Playing() when playing != null:
return playing(_that.visibleProduct,_that.guessingProduct,_that.score,_that.remainingProduct,_that.bestScore,_that.prefs);case GameOver() when gameOver != null:
return gameOver(_that.score,_that.prefs);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  loading,required TResult Function( String message)  error,required TResult Function( Product visibleProduct,  Product guessingProduct,  int score,  List<Product> remainingProduct,  int bestScore,  SharedPreferences prefs)  playing,required TResult Function( int score,  SharedPreferences prefs)  gameOver,}) {final _that = this;
switch (_that) {
case Loading():
return loading();case Error():
return error(_that.message);case Playing():
return playing(_that.visibleProduct,_that.guessingProduct,_that.score,_that.remainingProduct,_that.bestScore,_that.prefs);case GameOver():
return gameOver(_that.score,_that.prefs);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  loading,TResult? Function( String message)?  error,TResult? Function( Product visibleProduct,  Product guessingProduct,  int score,  List<Product> remainingProduct,  int bestScore,  SharedPreferences prefs)?  playing,TResult? Function( int score,  SharedPreferences prefs)?  gameOver,}) {final _that = this;
switch (_that) {
case Loading() when loading != null:
return loading();case Error() when error != null:
return error(_that.message);case Playing() when playing != null:
return playing(_that.visibleProduct,_that.guessingProduct,_that.score,_that.remainingProduct,_that.bestScore,_that.prefs);case GameOver() when gameOver != null:
return gameOver(_that.score,_that.prefs);case _:
  return null;

}
}

}

/// @nodoc


class Loading implements Gamestate {
  const Loading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Loading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'Gamestate.loading()';
}


}




/// @nodoc


class Error implements Gamestate {
  const Error(this.message);
  

 final  String message;

/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCopyWith<Error> get copyWith => _$ErrorCopyWithImpl<Error>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Error&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode => Object.hash(runtimeType,message);

@override
String toString() {
  return 'Gamestate.error(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCopyWith<$Res> implements $GamestateCopyWith<$Res> {
  factory $ErrorCopyWith(Error value, $Res Function(Error) _then) = _$ErrorCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCopyWithImpl<$Res>
    implements $ErrorCopyWith<$Res> {
  _$ErrorCopyWithImpl(this._self, this._then);

  final Error _self;
  final $Res Function(Error) _then;

/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(Error(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class Playing implements Gamestate {
  const Playing({required this.visibleProduct, required this.guessingProduct, required this.score, required final  List<Product> remainingProduct, this.bestScore = 0, required this.prefs}): _remainingProduct = remainingProduct;
  

 final  Product visibleProduct;
 final  Product guessingProduct;
 final  int score;
 final  List<Product> _remainingProduct;
 List<Product> get remainingProduct {
  if (_remainingProduct is EqualUnmodifiableListView) return _remainingProduct;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_remainingProduct);
}

@JsonKey() final  int bestScore;
 final  SharedPreferences prefs;

/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayingCopyWith<Playing> get copyWith => _$PlayingCopyWithImpl<Playing>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Playing&&(identical(other.visibleProduct, visibleProduct) || other.visibleProduct == visibleProduct)&&(identical(other.guessingProduct, guessingProduct) || other.guessingProduct == guessingProduct)&&(identical(other.score, score) || other.score == score)&&const DeepCollectionEquality().equals(other._remainingProduct, _remainingProduct)&&(identical(other.bestScore, bestScore) || other.bestScore == bestScore)&&(identical(other.prefs, prefs) || other.prefs == prefs));
}


@override
int get hashCode => Object.hash(runtimeType,visibleProduct,guessingProduct,score,const DeepCollectionEquality().hash(_remainingProduct),bestScore,prefs);

@override
String toString() {
  return 'Gamestate.playing(visibleProduct: $visibleProduct, guessingProduct: $guessingProduct, score: $score, remainingProduct: $remainingProduct, bestScore: $bestScore, prefs: $prefs)';
}


}

/// @nodoc
abstract mixin class $PlayingCopyWith<$Res> implements $GamestateCopyWith<$Res> {
  factory $PlayingCopyWith(Playing value, $Res Function(Playing) _then) = _$PlayingCopyWithImpl;
@useResult
$Res call({
 Product visibleProduct, Product guessingProduct, int score, List<Product> remainingProduct, int bestScore, SharedPreferences prefs
});


$ProductCopyWith<$Res> get visibleProduct;$ProductCopyWith<$Res> get guessingProduct;

}
/// @nodoc
class _$PlayingCopyWithImpl<$Res>
    implements $PlayingCopyWith<$Res> {
  _$PlayingCopyWithImpl(this._self, this._then);

  final Playing _self;
  final $Res Function(Playing) _then;

/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? visibleProduct = null,Object? guessingProduct = null,Object? score = null,Object? remainingProduct = null,Object? bestScore = null,Object? prefs = null,}) {
  return _then(Playing(
visibleProduct: null == visibleProduct ? _self.visibleProduct : visibleProduct // ignore: cast_nullable_to_non_nullable
as Product,guessingProduct: null == guessingProduct ? _self.guessingProduct : guessingProduct // ignore: cast_nullable_to_non_nullable
as Product,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,remainingProduct: null == remainingProduct ? _self._remainingProduct : remainingProduct // ignore: cast_nullable_to_non_nullable
as List<Product>,bestScore: null == bestScore ? _self.bestScore : bestScore // ignore: cast_nullable_to_non_nullable
as int,prefs: null == prefs ? _self.prefs : prefs // ignore: cast_nullable_to_non_nullable
as SharedPreferences,
  ));
}

/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get visibleProduct {
  
  return $ProductCopyWith<$Res>(_self.visibleProduct, (value) {
    return _then(_self.copyWith(visibleProduct: value));
  });
}/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProductCopyWith<$Res> get guessingProduct {
  
  return $ProductCopyWith<$Res>(_self.guessingProduct, (value) {
    return _then(_self.copyWith(guessingProduct: value));
  });
}
}

/// @nodoc


class GameOver implements Gamestate {
  const GameOver({required this.score, required this.prefs});
  

 final  int score;
 final  SharedPreferences prefs;

/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GameOverCopyWith<GameOver> get copyWith => _$GameOverCopyWithImpl<GameOver>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GameOver&&(identical(other.score, score) || other.score == score)&&(identical(other.prefs, prefs) || other.prefs == prefs));
}


@override
int get hashCode => Object.hash(runtimeType,score,prefs);

@override
String toString() {
  return 'Gamestate.gameOver(score: $score, prefs: $prefs)';
}


}

/// @nodoc
abstract mixin class $GameOverCopyWith<$Res> implements $GamestateCopyWith<$Res> {
  factory $GameOverCopyWith(GameOver value, $Res Function(GameOver) _then) = _$GameOverCopyWithImpl;
@useResult
$Res call({
 int score, SharedPreferences prefs
});




}
/// @nodoc
class _$GameOverCopyWithImpl<$Res>
    implements $GameOverCopyWith<$Res> {
  _$GameOverCopyWithImpl(this._self, this._then);

  final GameOver _self;
  final $Res Function(GameOver) _then;

/// Create a copy of Gamestate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? score = null,Object? prefs = null,}) {
  return _then(GameOver(
score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,prefs: null == prefs ? _self.prefs : prefs // ignore: cast_nullable_to_non_nullable
as SharedPreferences,
  ));
}


}

// dart format on
