// Fichier: lib/screens/category_expenses_screen.dart

import 'package:flutter/material.dart';

// Classe de modèle pour une dépense (à réutiliser ici)
class Expense {
  final String category;
  final double amount;
  final String date;
  final IconData icon;

  Expense({
    required this.category,
    required this.amount,
    required this.date,
    required this.icon,
  });
}

class CategoryExpensesScreen extends StatelessWidget {
  final String categoryName;

  CategoryExpensesScreen({super.key, required this.categoryName});

  // Données simulées pour toutes les dépenses, directement dans cette classe
  final List<Expense> _allExpenses = [
    Expense(
      category: 'Courses',
      amount: 250.00,
      date: '19 Août',
      icon: Icons.shopping_bag_outlined,
    ),
    Expense(
      category: 'Restaurant',
      amount: 120.00,
      date: '18 Août',
      icon: Icons.restaurant_menu_outlined,
    ),
    Expense(
      category: 'Transport',
      amount: 45.00,
      date: '17 Août',
      icon: Icons.commute_outlined,
    ),
    Expense(
      category: 'Loisirs',
      amount: 300.00,
      date: '17 Août',
      icon: Icons.movie_filter_outlined,
    ),
    Expense(
      category: 'Essence',
      amount: 180.00,
      date: '16 Août',
      icon: Icons.local_gas_station_outlined,
    ),
    Expense(
      category: 'Restaurant',
      amount: 80.00,
      date: '15 Août',
      icon: Icons.restaurant_menu_outlined,
    ),
    Expense(
      category: 'Loisirs',
      amount: 50.00,
      date: '14 Août',
      icon: Icons.movie_filter_outlined,
    ),
    Expense(
      category: 'Transport',
      amount: 30.00,
      date: '14 Août',
      icon: Icons.commute_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // On filtre les dépenses à partir des données statiques de cette classe
    final filteredExpenses = _allExpenses
        .where((expense) => expense.category == categoryName)
        .toList();
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(categoryName)),
      body: filteredExpenses.isEmpty
          ? Center(
              child: Text(
                'Aucune dépense trouvée pour cette catégorie.',
                style: theme.textTheme.bodyMedium,
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: filteredExpenses.length,
              itemBuilder: (context, index) {
                final expense = filteredExpenses[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8.0),
                  child: ListTile(
                    leading: Icon(
                      expense.icon,
                      color: theme.colorScheme.secondary,
                    ),
                    title: Text(
                      '${expense.amount.toStringAsFixed(2)} MAD',
                      style: theme.textTheme.titleLarge?.copyWith(fontSize: 18),
                    ),
                    subtitle: Text(
                      expense.date,
                      style: theme.textTheme.bodyMedium,
                    ),
                  ),
                );
              },
            ),
    );
  }
}
