import 'package:flutter/material.dart';
import 'dart:async'; // Nécessaire pour Timer

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Configure un timer pour naviguer vers l'écran d'accueil après 3 secondes
    Timer(const Duration(seconds: 5), () {
      Navigator.of(context).pushReplacementNamed('/home');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50], // Arrière-plan très clair
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Icône simplifiée pour l'application
            Icon(
              Icons.savings_outlined, // Icône liée aux dépenses/économies
              size: 100.0,
              color: Theme.of(
                context,
              ).primaryColor, // Utilise la couleur primaire du thème (violet)
            ),
            const SizedBox(height: 20.0),
            // Texte du titre de l'application
            Text(
              'Gestionnaire de Dépenses',
              style: TextStyle(
                color: Theme.of(context).primaryColor,
                fontSize: 24.0,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10.0),
            Text(
              'Bienvenue',
              style: TextStyle(
                color: Colors.grey[600], // Texte en gris plus doux
                fontSize: 16.0,
                fontStyle: FontStyle.italic,
              ),
            ),
            const SizedBox(height: 50.0),
            // Indicateur de chargement simple
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(
                Theme.of(context).primaryColor,
              ),
              strokeWidth: 3, // Épaisseur réduite
            ),
          ],
        ),
      ),
    );
  }
}
