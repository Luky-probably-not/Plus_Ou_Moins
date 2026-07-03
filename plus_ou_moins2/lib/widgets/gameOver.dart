import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plus_ou_moins/provider/gameManager.dart';
import 'package:shared_preferences/shared_preferences.dart';

class GameoverScreen extends ConsumerWidget {
  const GameoverScreen({super.key, required this.score, required this.prefs});

  final int score;
  final SharedPreferences prefs;
  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final controller = ref.read(gameProvider.notifier);

    int bestScore = prefs.getInt("best_score") ?? 0;
    return Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Score : ${score.toString()}'),
            Text('Best Score : ${bestScore.toString()}'),
            TextButton(onPressed: controller.replay, child: Text("Rejouer ?"))
          ],
        ));
  }
}