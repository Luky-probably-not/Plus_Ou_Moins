import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plus_ou_moins/models/Product/Product.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'GameState.freezed.dart';

@freezed
sealed class Gamestate with _$Gamestate {
  const factory Gamestate.loading() = Loading;
  const factory Gamestate.error(String message) = Error;
  const factory Gamestate.playing({
    required Product visibleProduct,
    required Product guessingProduct,
    required int score,
    required List<Product> remainingProduct,
    @Default(0) int bestScore,
    required SharedPreferences prefs,
  }) = Playing;
  const factory Gamestate.gameOver({required int score, required SharedPreferences prefs}) = GameOver;
}