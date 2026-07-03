import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:plus_ou_moins/models/Product/Product.dart';

part 'GameState.freezed.dart';

@freezed
sealed class Gamestate with _$Gamestate {
  const factory Gamestate.loading() = Loading;
  const factory Gamestate.error(String message) = Error;
  const factory Gamestate.playing({
    required Product visibleProduct,
    required Product guessingProduct,
    required int score,
    required List<Product> remainingProduct
  }) = Playing;
  const factory Gamestate.gameOver({required int score}) = GameOver;
}