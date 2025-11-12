import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.backgroundDark,
            const Color.fromARGB(255, 22, 30, 87),
            AppColors.primaryPurple,
          ],
          stops: const [0.0, 0.7, 1.0],
        ),
      ),
      child: child,
    );
  }
}