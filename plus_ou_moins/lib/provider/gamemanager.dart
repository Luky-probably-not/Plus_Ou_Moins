import 'package:flutter_riverpod/legacy.dart';
import 'package:plus_ou_moins/models/GameState/GameState.dart';
import 'package:plus_ou_moins/services/product_api.dart';

var gameProvider =
  StateNotifierProvider<GameManager, Gamestate>((ref) => GameManager());

class GameManager extends StateNotifier<Gamestate> {
  GameManager() : super(Gamestate.loading())
  {
    start();
  }
 
  void start() async {
    try {
      state = Gamestate.loading();
      var products = await ProductService.fetchProducts();
      products.shuffle();
      var visibleProduct = products.removeAt(0);    
      visibleProduct = visibleProduct.copyWith(isVisible: true);
      var guessingProduct = products.removeAt(1);
      var score = 0;
      state = Gamestate.playing(
        visibleProduct: visibleProduct,
        guessingProduct: guessingProduct,
        score: score,
        remainingProduct: products);
    } catch (e)
    {
      state = Gamestate.error(e.toString());
    }
 }

 void guess({bool isGuessingHigher = false}) async {
  var current = state;

  if (current is !Playing) return;

  var isHigher = current.guessingProduct.price > current.visibleProduct.price;

  var valid = current.guessingProduct.price == current.visibleProduct.price;

  var point = (isHigher == isGuessingHigher) || valid;

  var visibleProduct = current.guessingProduct.copyWith(isVisible : true);
  state = current.copyWith(guessingProduct: visibleProduct);

  await Future.delayed(Duration(seconds: 1));
  if (!point) {
    state = Gamestate.gameOver(score: current.score);
    return;
  }
  var remaining = current.remainingProduct.toList();

  if (remaining.length < 2) {
    remaining = await ProductService.fetchProducts();
  }

  var visible = remaining.removeAt(0);
  visible = visible.copyWith(isVisible: true);
  var guessing = remaining.removeAt(1);
  remaining.shuffle();
  state = current.copyWith(
    score: current.score+1,
    visibleProduct: visible,
    guessingProduct: guessing,
    remainingProduct: remaining);
 }

  void guessHigher() => guess(isGuessingHigher: true);

  void guessLower() => guess(isGuessingHigher: false);

  void replay() {
    start();
  }
}
