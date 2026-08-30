import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Paleta e tipografia centralizadas do app.
///
/// Tema inspirado em tons terrosos e quentes — combinam bem com o
/// assunto (cachorros!) e fogem do azul padrão que todo app Material
/// acaba tendo quando ninguém mexe no tema.
class AppTheme {
  AppTheme._();

  static const primaryColor = Color(0xFFE07A5F); // terracota
  static const secondaryColor = Color(0xFF3D405B); // azul petróleo escuro
  static const backgroundColor = Color(0xFFFAF3E9); // creme quente

  static ThemeData get light {
    final baseTextTheme = GoogleFonts.nunitoTextTheme();

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryColor,
        secondary: secondaryColor,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: backgroundColor,
      textTheme: baseTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundColor,
        foregroundColor: secondaryColor,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: secondaryColor,
        ),
      ),
      cardTheme: CardTheme(
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.08),
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: primaryColor.withOpacity(0.12),
        labelStyle: const TextStyle(
          color: secondaryColor,
          fontWeight: FontWeight.w600,
        ),
        side: BorderSide.none,
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: primaryColor.withOpacity(0.15),
        labelTextStyle: WidgetStateProperty.all(
          GoogleFonts.nunito(fontWeight: FontWeight.w600, fontSize: 12),
        ),
      ),
    );
  }
}
