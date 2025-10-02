import 'package:flutter/material.dart';
import 'package:sms_e_park/app_theme.dart';

class ErrorContainerWidget extends StatelessWidget {
  final String errorText;

  const ErrorContainerWidget({super.key, required this.errorText});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 30,
      padding: const EdgeInsets.all(8),
      color: const Color(0xff7DBE88),
      child: Text(
        errorText,
        style: TextStyle(color: context.getColorScheme().error),
      ),
    );
  }
}