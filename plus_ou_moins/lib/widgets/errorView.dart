import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plus_ou_moins/provider/gameManager.dart';

class Errorview extends ConsumerWidget {
  const Errorview({super.key, required this.error});

  final String error;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(gameProvider.notifier);
    return Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(error),
            TextButton(onPressed: controller.replay, child: Text("Rejouer ?"))
          ],
        ));
  }
}