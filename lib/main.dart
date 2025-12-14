import 'package:expense_tracker/screens/add_expense_screen.dart';
import 'package:expense_tracker/screens/category_expenses_screen.dart';
import 'package:expense_tracker/screens/home_screen.dart';
import 'package:expense_tracker/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Nouvelle palette de couleurs moderne et minimaliste
    const Color primaryDarkGrey = Color(0xFF2C3E50); // Gris foncé
    const Color onPrimaryLightGrey = Color(0xFFECF0F1); // Gris très clair
    const Color accentSoftGreen = Color(
      0xFF2ECC71,
    ); // Vert doux pour les accents
    const Color onAccentWhite =
        Colors.white; // Blanc pour le texte/icônes sur les accents
    const Color pureWhite = Colors.white; // Fond principal
    const Color surfaceWhite = Color(
      0xFFF9F9F9,
    ); // Blanc légèrement cassé pour les surfaces
    const Color textBodyGrey = Color(0xFF7F8C8D); // Gris pour le corps du texte
    const Color hintTextGrey = Color(0xFFBDC3C7); // Gris pour les textes d'aide

    return MaterialApp(
      title: 'Gestion des Dépenses',
      debugShowCheckedModeBanner: false, // Ruban de debug désactivé
      theme: ThemeData(
        // Utilisation de la nouvelle palette de couleurs
        colorScheme: const ColorScheme.light(
          primary: primaryDarkGrey,
          onPrimary: onPrimaryLightGrey,
          secondary: accentSoftGreen,
          onSecondary: onAccentWhite,
          surface: surfaceWhite,
          onSurface: textBodyGrey,
          background: pureWhite,
          onBackground: textBodyGrey,
          error: Colors.redAccent,
        ),
        // Fond principal de l'application
        scaffoldBackgroundColor: pureWhite,
        // Style de texte global
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 72.0,
            fontWeight: FontWeight.bold,
            color: primaryDarkGrey,
          ),
          titleLarge: TextStyle(
            fontSize: 36.0,
            fontWeight: FontWeight.w600,
            color: primaryDarkGrey,
          ),
          bodyMedium: TextStyle(fontSize: 14.0, color: textBodyGrey),
        ),
        // Design arrondi et doux pour les cartes
        cardTheme: const CardThemeData(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15.0)),
          ),
          elevation: 5,
          color: pureWhite,
          surfaceTintColor: Colors.transparent,
        ),
        // Style de l'AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: pureWhite,
          foregroundColor: primaryDarkGrey,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: primaryDarkGrey,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        // Style des boutons
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: accentSoftGreen,
            foregroundColor: onAccentWhite,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            elevation: 3,
            shadowColor: Colors.black.withOpacity(0.2),
          ),
        ),
        // Style de la barre de navigation inférieure
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: surfaceWhite,
          selectedItemColor: accentSoftGreen,
          unselectedItemColor: hintTextGrey,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: TextStyle(fontWeight: FontWeight.normal),
          type: BottomNavigationBarType.fixed,
          elevation: 8,
        ),
        // Style pour les champs de texte (inputs)
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
          hintStyle: const TextStyle(color: hintTextGrey),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
      // Le SplashScreen est le point d'entrée initial de l'application
      initialRoute: '/',
      // Définition de toutes les routes
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const HomeScreen(),
        '/add-expense': (context) => const AddExpenseScreen(),
      },
      // Utilisation de `onGenerateRoute` pour les routes avec arguments
      onGenerateRoute: (settings) {
        if (settings.name == '/category-expenses') {
          // Récupère l'argument passé (le nom de la catégorie)
          final args = settings.arguments as String?;
          // Si l'argument est null, on retourne à la page d'accueil
          if (args == null) {
            return MaterialPageRoute(builder: (context) => const HomeScreen());
          }
          // Sinon, on retourne la page de détails de la catégorie avec l'argument
          return MaterialPageRoute(
            builder: (context) => CategoryExpensesScreen(categoryName: args),
          );
        }
        return null;
      },
    );
  }
}
