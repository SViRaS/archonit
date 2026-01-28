import 'package:archonit/src/constants/fonts.dart';
import 'package:flutter/material.dart';

part 'common/text_theme.dart';

ThemeData themeData() => ThemeData(
  colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.white,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: Colors.white,
      textTheme: _textTheme,
);