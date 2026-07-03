import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';

class Loadingview extends StatelessWidget {
  const Loadingview({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(          // ← ajoute ça
      body: Center(
        child: LoadingAnimationWidget.hexagonDots(
          color: Colors.black,
          size: 100,
        ),
      ),
    );
  }
}