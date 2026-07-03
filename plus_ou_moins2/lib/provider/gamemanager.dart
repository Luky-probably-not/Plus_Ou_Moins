import 'package:flutter_riverpod/legacy.dart';
import 'package:plus_ou_moins/models/GameState/GameState.dart';
import 'package:plus_ou_moins/services/productSource.dart';
import 'package:plus_ou_moins/services/product_api.dart';
import 'package:plus_ou_moins/services/product_local.dart';
import 'package:shared_preferences/shared_preferences.dart';


var apiProductService = ApiProductService();
var localProductService = LocalProductService();
var gameProvider =
  StateNotifierProvider<GameManager, Gamestate>((ref) => GameManager(sourceProducts: localProductService));

class GameManager extends StateNotifier<Gamestate> {
  GameManager({required this.sourceProducts}) : super(Gamestate.loading())
  {
    start();
  }
 
  final Productsource sourceProducts;
  SharedPreferences? prefs;
  void start() async {
    prefs = await SharedPreferences.getInstance();
    int bestScore = prefs!.getInt("best_score") ?? 0;
    try {
      state = Gamestate.loading();
      var products = await sourceProducts.loadProducts();
      products.shuffle();
      var visibleProduct = products.removeAt(0);    
      visibleProduct = visibleProduct.copyWith(isVisible: true);
      var guessingProduct = products.removeAt(1);
      var score = 0;
      state = Gamestate.playing(
        visibleProduct: visibleProduct,
        guessingProduct: guessingProduct,
        score: score,
        remainingProduct: products,
        bestScore: bestScore,
        prefs: prefs!);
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
    state = Gamestate.gameOver(score: current.score, prefs: prefs!);
    return;
  }
  var remaining = current.remainingProduct.toList();

  if (remaining.length < 2) {
    remaining = await sourceProducts.loadProducts();
  }

  var visible = remaining.removeAt(0);
  visible = visible.copyWith(isVisible: true);
  var guessing = remaining.removeAt(1);
  remaining.shuffle();
  int newScore = current.score+1;

  int bestScore = prefs!.getInt("best_score") ?? 0;
  if (newScore > bestScore) {
    prefs!.setInt("best_score", newScore);
    bestScore = newScore;
  }

  state = current.copyWith(
    score: newScore,
    visibleProduct: visible,
    guessingProduct: guessing,
    remainingProduct: remaining,
    bestScore: bestScore,
    prefs: prefs!);
 }

  void guessHigher() => guess(isGuessingHigher: true);

  void guessLower() => guess(isGuessingHigher: false);

  void replay() {
    start();
  }
}
