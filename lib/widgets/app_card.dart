import 'package:flutter/material.dart';
import '../config/app_theme.dart';

class AppCard extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap;
  final bool noBorder;

  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.noBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: noBorder ? AppDecorations.cardNoBorder : AppDecorations.card,
        padding: const EdgeInsets.all(16),
        child: child,
      ),
    );
  }
}
