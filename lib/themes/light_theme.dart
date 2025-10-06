import 'package:flutter/material.dart';

get lightTheme {
  return ThemeData().copyWith(
    useMaterial3: true,
    cardTheme: const CardThemeData(color: Color.fromARGB(255, 250, 250, 250)),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color.fromARGB(255, 189, 189, 189),
    ),
    scaffoldBackgroundColor: const Color.fromARGB(255, 238, 238, 238),
    appBarTheme: const AppBarTheme(
      color: Color.fromARGB(255, 238, 238, 238),
      titleTextStyle: TextStyle(
        fontSize: 28,
        color: Colors.black,
        fontWeight: FontWeight.w700,
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom().copyWith(
        iconColor: const MaterialStatePropertyAll(
          Color.fromARGB(255, 189, 189, 189),
        ),
      ),
    ),
  );
}
