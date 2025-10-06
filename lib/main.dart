import 'package:flutter/material.dart';
import 'package:note_app_new/themes/light_theme.dart';
import 'package:note_app_new/widgets/main_page.dart';

void main() {
  runApp(
    MaterialApp(
      home: const MainPage(),
      theme: lightTheme,
      debugShowCheckedModeBanner: false,
    ),
  );
}
