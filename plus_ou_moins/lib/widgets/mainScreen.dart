import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plus_ou_moins/models/GameState/GameState.dart';
import 'package:plus_ou_moins/provider/gameManager.dart';
import 'package:plus_ou_moins/widgets/errorView.dart';
import 'package:plus_ou_moins/widgets/gameOver.dart';
import 'package:plus_ou_moins/widgets/loadingView.dart';
import 'package:plus_ou_moins/widgets/playingview.dart';

class Mainscreen extends ConsumerWidget {
  const Mainscreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // TODO: implement build
    final state = ref.watch(gameProvider);
    final controller = ref.watch(gameProvider.notifier);
    
    return switch (state) {
      Playing() => Playingview(state: state),
      GameOver(:final score) => GameoverScreen(score: score),
      Loading() => Loadingview(),
      Error(:final message) => Errorview(error: message),
    };
  }
}
