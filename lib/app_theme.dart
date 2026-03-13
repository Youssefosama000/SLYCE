import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const kBgColor = Color(0xFFF5EDE0);
const kPrimaryGreen = Color(0xFF4A7C59);
const kDarkGreen = Color(0xFF2E5B3F);
const kDarkColor = Color(0xFF1C1C1C);
const kGreyColor = Color(0xFF9E9E9E);
const kLightGrey = Color(0xFFD8D0C4);
const kCardColor = Color(0xFFEDE5D5);
const kWhite = Color(0xFFFFFFFF);

class AppTheme {
  static ThemeData get theme => ThemeData(
        scaffoldBackgroundColor: kBgColor,
        colorScheme: const ColorScheme.light(
          primary: kPrimaryGreen,
          surface: kBgColor,
        ),
        textTheme: GoogleFonts.interTextTheme(
          ThemeData.light().textTheme,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: kBgColor,
          elevation: 0,
          iconTheme: IconThemeData(color: kDarkColor),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kCardColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: kPrimaryGreen, width: 1.5),
          ),
          hintStyle: GoogleFonts.inter(
            color: kGreyColor,
            fontSize: 15,
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        ),
      );
}
