import 'package:lottie/lottie.dart';
import 'package:flutter/material.dart';

class TargetGifIcon extends StatelessWidget {
  final double progress;
  final bool achieved;

  const TargetGifIcon({
    super.key,
    required this.progress,
    required this.achieved,
  });

  String _gifPath() {
    if (achieved) return 'assets/lottie/success.json';
    if (progress > 0.75) return 'assets/lottie/fire.json';
    if (progress > 0.5) return 'assets/lottie/progress.json';
    if (progress > 0.25) return 'assets/lottie/cart.json';
    return 'assets/lottie/idle.json';
  }

  @override
  Widget build(BuildContext context) {
    return Lottie.asset(_gifPath(), height: 48, repeat: true);
  }
}
