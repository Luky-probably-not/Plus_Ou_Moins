import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plus_ou_moins/models/GameState/GameState.dart';
import 'package:plus_ou_moins/models/Product/Product.dart';
import 'package:plus_ou_moins/provider/gameManager.dart';

class Playingview extends ConsumerWidget {
  const Playingview({super.key, required this.state});

  final Playing state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(gameProvider.notifier);
    return 
      Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScoreBar(score: state.score, bestScore: state.bestScore,),
            ProductView(product: state.visibleProduct),
            ProductView(product: state.guessingProduct),
            BoutonGuess(action: controller.guessHigher, text: "Plus"),
            BoutonGuess(action: controller.guessLower, text: "Moins")

          ],
        )
    );
  }
}

class ScoreBar extends StatelessWidget {
  const ScoreBar({super.key, required this.score, required this.bestScore});

  final int score;
  final int bestScore;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('Score actuel : $score', style:const TextStyle(fontSize: 18)),
        const SizedBox(height: 8,),
        Text('Meilleur score : $bestScore', style:const TextStyle(fontSize: 18)),
        const SizedBox(height: 8,)
      ],
    );
  }
}

class ProductView extends StatelessWidget {
  const ProductView({super.key, required this.product});

  final Product product;


  @override
  Widget build(BuildContext context) {
    return product.isVisible ?
      Card(
        margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
        child: Padding(
          padding: EdgeInsets.all(6.0),
          child: ListTile(
            leading: Image.network(product.thumbnail),
            title: Text(product.name),
            subtitle: Text(product.price.toString()),
          )
        )
      ) : 
      Card(
        margin: EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
        child: Padding(
          padding: EdgeInsets.all(6.0),
          child: ListTile(
            leading: Image.network(product.thumbnail),
            title: Text(product.name),
            subtitle: Text("???"),
          )
        )
      );
  }
}

class BoutonGuess extends StatelessWidget {
  const BoutonGuess({super.key, required this.action, required this.text});

  final VoidCallback action;
  final String text;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return TextButton(
      onPressed: action,
      child: Text(text)
    );
  }
}