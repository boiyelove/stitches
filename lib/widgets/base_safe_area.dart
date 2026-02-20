import 'package:flutter/material.dart';

class BaseSafeArea extends StatelessWidget {
  const BaseSafeArea({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(child: child);
  }
}
