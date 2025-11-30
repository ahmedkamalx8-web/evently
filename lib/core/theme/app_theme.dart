import 'package:evently/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

abstract class AppTheme {
  static ThemeData lightTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.purple,
      onPrimary: AppColors.lightBlue,
      secondary: AppColors.black,
      onSecondary: AppColors.lightBlue,
      error: Colors.red,
      onError: Colors.white,
      surface: AppColors.lightBlue,
      onSurface: AppColors.black,
    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.purple,
          selectedItemColor: AppColors.lightBlue,
      unselectedItemColor: AppColors.lightBlue


    ),
    filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
          padding: EdgeInsets.all(16),
      textStyle: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold )

    )),
      elevatedButtonTheme: ElevatedButtonThemeData(style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
          padding: EdgeInsets.all(16),
          textStyle: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold )

      )),
      outlinedButtonTheme: OutlinedButtonThemeData(style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
          padding: EdgeInsets.all(16),
          textStyle: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold ),
        foregroundColor: AppColors.purple,
        side: BorderSide(
          color: AppColors.purple,
          width: 1
        ))),
    appBarTheme: AppBarTheme(
backgroundColor: Colors.transparent,
      foregroundColor: AppColors.purple,
      surfaceTintColor: Colors.transparent,
      centerTitle: true),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: AppColors.grey,
      suffixIconColor: AppColors.grey,
      hintStyle: TextStyle(fontSize: 14 , color: AppColors.grey),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
         color:    AppColors.grey,
          width: 1
        ),

      ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color:    AppColors.grey,
              width: 1
          ),

        ),
        errorBorder :OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color:  Colors.red,
              width: 1
          ),),
      focusedErrorBorder  :OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color:  Colors.red,
            width: 1
        ),),

    ),
    textTheme: TextTheme(
      titleLarge:TextStyle(color: AppColors.purple),
      titleMedium:TextStyle(color: AppColors.purple),
      titleSmall:TextStyle(color: AppColors.purple),
      bodyLarge: TextStyle(color: AppColors.grey),
      bodyMedium: TextStyle(color: AppColors.grey),
      bodySmall: TextStyle(color: AppColors.grey),
      labelLarge: TextStyle(color: AppColors.black),
      labelMedium: TextStyle(color: AppColors.black),
      labelSmall: TextStyle(color: AppColors.black),
    )

  );
  static ThemeData darkTheme = ThemeData(
    colorScheme: ColorScheme(
      brightness: Brightness.dark,
      primary: AppColors.purple,
      onPrimary: AppColors.darkPurple,
      secondary: AppColors.offWhite,
      onSecondary: AppColors.darkPurple,
      error: Colors.red,
      onError: Colors.white,
      surface: AppColors.darkPurple,
      onSurface: AppColors.offWhite,
    ),

      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.darkPurple,
          selectedItemColor: AppColors.offWhite,
          unselectedItemColor: AppColors.offWhite


      ),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
          padding: EdgeInsets.all(16),
          textStyle: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold )

      )),
      elevatedButtonTheme: ElevatedButtonThemeData(style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
          padding: EdgeInsets.all(16),
          textStyle: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold )

      )),
      outlinedButtonTheme: OutlinedButtonThemeData(style: FilledButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16),),
          padding: EdgeInsets.all(16),
          textStyle: TextStyle(fontSize: 20 , fontWeight: FontWeight.bold ),
          foregroundColor: AppColors.purple,
          side: BorderSide(
              color: AppColors.purple,
              width: 1
          )

      )),
      appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      foregroundColor: AppColors.purple,
      surfaceTintColor: Colors.transparent,
      centerTitle: true),
    inputDecorationTheme: InputDecorationTheme(
      prefixIconColor: AppColors.offWhite,
      suffixIconColor: AppColors.offWhite,
      hintStyle: TextStyle(fontSize: 14 , color: AppColors.offWhite),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color:    AppColors.purple,
            width: 1
        ),

      ),
      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color:    AppColors.purple,
            width: 1
        ),

      ),
      errorBorder :OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color:  Colors.red,
            width: 1
        ),),
      focusedErrorBorder  :OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
            color:  Colors.red,
            width: 1
        ),),

    ),
      textTheme: TextTheme(
        titleLarge:TextStyle(color: AppColors.purple),
        titleMedium:TextStyle(color: AppColors.purple),
        titleSmall:TextStyle(color: AppColors.purple),
        bodyLarge: TextStyle(color: AppColors.offWhite),
        bodyMedium: TextStyle(color: AppColors.offWhite),
        bodySmall: TextStyle(color: AppColors.offWhite),
        labelLarge: TextStyle(color: AppColors.offWhite),
        labelMedium: TextStyle(color: AppColors.offWhite),
        labelSmall: TextStyle(color: AppColors.offWhite),
      )

  );
}
