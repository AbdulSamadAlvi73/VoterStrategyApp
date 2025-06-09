import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constant/design_const.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
      scaffoldBackgroundColor: DesignConst.kScreenBackgroundColor,
      appBarTheme: AppBarTheme(
        backgroundColor: DesignConst.kAppBarColor
      ),
      //color theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.amber,
        elevation: 8
      ),
      primaryColor: DesignConst
          .kPrimaryColor, // contrast to color white in entire app
      primaryColorDark: const Color(0xff00B3B3),
      primaryColorLight: const Color(0xffF3F6F9), //used in textfield
      disabledColor: DesignConst
          .kDisabledColor, // used as disabled color for primary color
      secondaryHeaderColor: const Color(0xff00B3B3),
      // used in the
      colorScheme: ColorScheme.fromSeed(
        seedColor: DesignConst.kPrimaryColor,
        primary: DesignConst.kPrimaryColor,
        secondary: DesignConst.kSecondaryColor,
        error: DesignConst.kErrorColor,
      ),
      // font family
      // fontFamily: 'Inter', // Set your desired font family here
      //text theme for your app
      textTheme: TextTheme(
        bodySmall: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w500,
          color: DesignConst.kDarkTextColor,
        ),
        // ///////////////////////////////
        headlineLarge: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: DesignConst.kDarkTextColor,
        ),
        // ///////////////////////////////
        headlineMedium: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          color: DesignConst.kDarkTextColor,
        ),
        headlineSmall: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: DesignConst.kDarkTextColor,
        ),
        //seeting screen use this below theme
        titleMedium: GoogleFonts.poppins(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: DesignConst.kDarkTextColor,
        ),
        titleSmall: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: DesignConst.kDarkTextColor,
        ),
        displaySmall: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w400,
          color: DesignConst.kDarkTextColor,
        ),
        displayMedium: GoogleFonts.poppins(
          fontWeight: FontWeight.w600, 
            fontSize: 14),
        displayLarge: GoogleFonts.manrope(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: DesignConst.kDarkTextColor,
        ),
        labelSmall: GoogleFonts.poppins(
          fontSize: 8,
          fontWeight: FontWeight.w700,
          color: DesignConst.kGreyTextColor,
          letterSpacing: 0.5,
        ),
        labelMedium: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: DesignConst.kDarkTextColor,
        ),
        labelLarge: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: DesignConst.kDarkTextColor,
        ),
      ),
      //Set check box theme
      radioTheme: RadioThemeData(
        splashRadius: 0,
        fillColor:
            WidgetStateProperty.resolveWith<Color>((Set<WidgetState> states) {
          if (states.contains(WidgetState.selected)) {
            return DesignConst
                .kPrimaryColor; // Color for selected radio button
          } else {
            return DesignConst
                .kBgGreyColor; // Color for unselected radio button
          }
        }),
      ),
      checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStateProperty.resolveWith<Color>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              // Color when checkbox is checked
              return DesignConst.kPrimaryColor;
            }
            // Color when checkbox is unchecked
            return DesignConst.kDarkTextColor;
          },
        ),
        side: WidgetStateBorderSide.resolveWith(
          (states) {
            if (states.contains(WidgetState.selected)) {
              return const BorderSide(
                color: DesignConst.kPrimaryColor,
                width: 1.0,
              );
            }
            return const BorderSide(
              color: DesignConst.kDarkTextColor,
              width: 1.0,
            );
          },
        ),
      ));
}
