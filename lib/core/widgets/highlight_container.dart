import 'package:flutter/material.dart';

class HighlightContainer extends StatelessWidget {
  final Widget child;

  const HighlightContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 17,
      decoration: BoxDecoration(
          color: const Color(0xffDFE6FD),
          borderRadius: BorderRadius.circular(4)),
      child: child,
    );
  }
}
