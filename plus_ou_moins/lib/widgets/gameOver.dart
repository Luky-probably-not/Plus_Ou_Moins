import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plus_ou_moins/provider/gameManager.dart';

class GameoverScreen extends ConsumerWidget {
  const GameoverScreen({super.key, required this.score});

  final int score;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(gameProvider.notifier);
    return Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Score : ${score.toString()}'),
            TextButton(onPressed: controller.replay, child: Text("Rejouer ?"))
          ],
        ));
  }
}