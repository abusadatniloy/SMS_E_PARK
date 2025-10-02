import 'package:flutter/material.dart';

const kPrimaryColor = Color(0xFF279239);
const kBorderColor = Color(0xFFAFB0B6);
const kPageBackgroundColor = Color(0xffFAFAFD);
const kTextColor = Color(0xFF191919);

class AppTheme {
  static ThemeData lightTheme(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
        seedColor: kPrimaryColor, brightness: Brightness.light);
    return ThemeData(
        colorScheme: colorScheme,
        appBarTheme: const AppBarTheme(
            color: kPrimaryColor,
            centerTitle: true,
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              height: 0.06,
              letterSpacing: 0.20,
            )),
        inputDecorationTheme: InputDecorationTheme(
          contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          isDense: true,
          fillColor: Colors.white,
          filled: true,
          hintStyle: context.getTextTheme().labelMedium?.copyWith(color: Colors.red),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: kBorderColor)),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: kBorderColor)),
          focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red)),
          errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red)),
        ),
        textTheme: TextTheme(
            headlineLarge: const TextStyle(
              fontSize: 34,
              color: kTextColor,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w600,
              height: 0.04,
              letterSpacing: 0.20,
            ),
            bodyMedium: const TextStyle(
              color: kTextColor,
              fontSize: 14,
              fontFamily: 'Poppins',
              fontWeight: FontWeight.w500,
              height: 0,
            ),
            bodyLarge: context.getTextTheme().labelMedium),
        scaffoldBackgroundColor: kPageBackgroundColor,
        elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
                backgroundColor: kPrimaryColor,
                foregroundColor: Colors.white,
                textStyle: context.getTextTheme().bodyLarge,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)))));
  }
}

InputDecoration appTextFieldInputDecoration(
        {required String labelText, String? hintText, String? errorText}) =>
    InputDecoration(
      labelText: labelText,
      hintText: hintText,
      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      isDense: true,
      enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kBorderColor)),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: kBorderColor)),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red)),
      errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: Colors.red)),
      errorText: errorText,
      fillColor: Colors.white,
      filled: true,
    );

extension ColorsX on BuildContext {
  ColorScheme getColorScheme() => Theme.of(this).colorScheme;
}

extension TextX on BuildContext {
  TextTheme getTextTheme() => Theme.of(this).textTheme;
}

 final appContainerBoxDecoration = BoxDecoration(
    color: Colors.white,
    border:
    Border.all(color: const Color(0xffE6E6E6)),
    borderRadius: BorderRadius.circular(12));

const appContainerPadding =  EdgeInsets.fromLTRB(12, 12, 12, 17);
