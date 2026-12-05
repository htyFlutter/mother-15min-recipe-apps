import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  //色決め
  static const Color mainColor = Color(0xFFF2E3D5);
  static const Color greenColor = Color(0xFF4CAF50);
  static const Color orangeColor = Color(0xFFF3722C);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF1A1A1A);
  static const Color grey = Color(0xFFD9D9D9);

  //それぞれの色を決める
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: mainColor,
    colorScheme: const ColorScheme(
      brightness: Brightness.light,
      primary: mainColor,
      onPrimary: white,
      secondary: greenColor,
      onSecondary: white,
      tertiary: orangeColor,
      onTertiary: white,
      error: Colors.redAccent,
      onError: white,
      surface: white,
      onSurface: black,
    ),
  );

  //フォント決め
  //基本フォント
  static TextStyle get base => GoogleFonts.kiwiMaru();

  //ボディ(コンテナ内)
  static TextStyle get bodyFonts =>
      GoogleFonts.kiwiMaru(fontSize: 24, color: black);

  //チャット内のフォント
  static TextStyle get chatFonts =>
      GoogleFonts.kiwiMaru(fontSize: 16, color: black);
}
