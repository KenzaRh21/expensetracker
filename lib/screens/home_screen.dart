import 'package:flutter/material.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:expense_tracker/screens/add_expense_screen.dart'; // Pour la page d'ajout
import 'package:expense_tracker/screens/category_expenses_screen.dart'; // Pour la nouvelle page

// Classe de modèle pour un objectif
class FinancialGoal {
  final String name;
  final double currentAmount;
  final double targetAmount;
  final Color color;

  FinancialGoal({
    required this.name,
    required this.currentAmount,
    required this.targetAmount,
    required this.color,
  });
}

// Classe de modèle pour une catégorie de dépense
class CategoryExpense {
  final String category;
  final double amount;
  final Color color;

  CategoryExpense({
    required this.category,
    required this.amount,
    required this.color,
  });
}

// Classe de modèle pour une dépense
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

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  // Données simulées pour toutes les dépenses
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

  final double _monthlyIncome = 2500.00;

  // Données simulées pour les objectifs financiers
  final List<FinancialGoal> _goals = [
    FinancialGoal(
      name: 'Voyage Japon',
      currentAmount: 850.00,
      targetAmount: 2000.00,
      color: Colors.blueAccent.shade200,
    ),
    FinancialGoal(
      name: 'Nouvel Ordinateur',
      currentAmount: 50.00,
      targetAmount: 1500.00,
      color: Colors.deepPurple.shade200,
    ),
    FinancialGoal(
      name: 'Fonds d\'urgence',
      currentAmount: 1200.00,
      targetAmount: 5000.00,
      color: Colors.teal.shade200,
    ),
  ];

  // Données simulées pour la répartition par catégorie
  final List<CategoryExpense> _categoryBreakdown = [
    CategoryExpense(
      category: 'Loisirs',
      amount: 350.00,
      color: Colors.orange.shade300,
    ),
    CategoryExpense(
      category: 'Courses',
      amount: 250.00,
      color: Colors.blue.shade300,
    ),
    CategoryExpense(
      category: 'Restaurant',
      amount: 200.00,
      color: Colors.green.shade300,
    ),
    CategoryExpense(
      category: 'Transport',
      amount: 75.00,
      color: Colors.red.shade300,
    ),
    CategoryExpense(
      category: 'Essence',
      amount: 180.00,
      color: Colors.purple.shade300,
    ),
  ];

  late final List<Widget> _pages = [
    _DashboardContent(
      allExpenses: _allExpenses, // On passe la liste complète
      monthlyIncome: _monthlyIncome,
      goals: _goals,
      categoryBreakdown: _categoryBreakdown,
    ),
    const _PlaceholderPage(text: 'Liste des Dépenses à venir ici !'),
    const _PlaceholderPage(text: 'Statistiques à venir ici !'),
    const _PlaceholderPage(text: 'Paramètres à venir ici !'),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Gestion des Dépenses',
          style: theme.appBarTheme.titleTextStyle,
        ),
      ),
      body: _pages[_currentIndex],
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/add-expense');
        },
        backgroundColor: theme.colorScheme.secondary,
        shape: const CircleBorder(),
        elevation: 10,
        child: Icon(
          Icons.add_rounded,
          color: theme.colorScheme.onSecondary,
          size: 35,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: theme.colorScheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 10,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: <Widget>[
              _buildNavItem(0, Icons.home_rounded, 'Accueil'),
              _buildNavItem(1, Icons.list_alt_rounded, 'Dépenses'),
              const SizedBox(width: 48),
              _buildNavItem(2, Icons.bar_chart_rounded, 'Statistiques'),
              _buildNavItem(3, Icons.settings_rounded, 'Paramètres'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    final theme = Theme.of(context);
    final isSelected = _currentIndex == index;

    return InkWell(
      onTap: () {
        setState(() {
          _currentIndex = index;
        });
      },
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6.0, horizontal: 4.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              icon,
              color: isSelected
                  ? theme.colorScheme.secondary
                  : theme.colorScheme.onSurface.withOpacity(0.7),
              size: 24,
            ),
            Text(
              label,
              style: TextStyle(
                color: isSelected
                    ? theme.colorScheme.secondary
                    : theme.colorScheme.onSurface.withOpacity(0.7),
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Contenu du tableau de bord avec les nouvelles sections
class _DashboardContent extends StatelessWidget {
  final List<Expense> allExpenses; // Nouvelle liste complète
  final double monthlyIncome;
  final List<FinancialGoal> goals;
  final List<CategoryExpense> categoryBreakdown;

  const _DashboardContent({
    Key? key,
    required this.allExpenses,
    required this.monthlyIncome,
    required this.goals,
    required this.categoryBreakdown,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final double totalExpenses = allExpenses.fold(
      0.0,
      (sum, item) => sum + item.amount,
    );
    final double currentBalance = monthlyIncome - totalExpenses;

    // Récupérer les 5 dernières dépenses pour la section "Dernières Dépenses"
    final List<Expense> recentExpenses = allExpenses.take(5).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _SummaryCard(
            balance: currentBalance,
            income: monthlyIncome,
            expenses: totalExpenses,
          ),
          const SizedBox(height: 25),
          _FinancialGoalsSection(goals: goals),
          const SizedBox(height: 25),
          _CategoryBreakdownSection(breakdown: categoryBreakdown),
          const SizedBox(height: 25),
          Text(
            'Dernières Dépenses',
            style: theme.textTheme.titleLarge?.copyWith(
              fontSize: 22,
              color: theme.colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 15),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: recentExpenses.length,
            itemBuilder: (context, index) {
              final expense = recentExpenses[index];
              return _buildExpenseTile(
                context,
                expense.category,
                '- ${expense.amount.toStringAsFixed(2)} MAD',
                expense.date,
                expense.icon,
                theme,
              );
            },
          ),
          const SizedBox(height: 120),
        ],
      ),
    );
  }

  Widget _buildExpenseTile(
    BuildContext context,
    String title,
    String amount,
    String date,
    IconData icon,
    ThemeData theme,
  ) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.0)),
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      color: theme.colorScheme.surface,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 10,
          horizontal: 15,
        ),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: theme.colorScheme.secondary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: theme.colorScheme.secondary, size: 28),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
            color: theme.colorScheme.onSurface,
          ),
        ),
        subtitle: Text(
          date,
          style: TextStyle(
            color: theme.colorScheme.onSurface.withOpacity(0.6),
            fontSize: 13,
          ),
        ),
        trailing: Text(
          amount,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.error,
            fontSize: 18,
          ),
        ),
        onTap: () {
          // Navigue vers la page de détails d'une dépense individuelle si tu en as une
        },
      ),
    );
  }
}

// Widget séparé pour la carte de résumé
class _SummaryCard extends StatelessWidget {
  final double balance;
  final double income;
  final double expenses;

  const _SummaryCard({
    required this.balance,
    required this.income,
    required this.expenses,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
      color: theme.colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Votre situation financière',
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 20,
                color: theme.colorScheme.onSurface.withOpacity(0.8),
                fontWeight: FontWeight.normal,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Solde actuel',
                  style: TextStyle(
                    fontSize: 18,
                    color: theme.colorScheme.onSurface.withOpacity(0.7),
                  ),
                ),
                Text(
                  '${balance.toStringAsFixed(2)} MAD',
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontSize: 28,
                    color: balance >= 0
                        ? theme.colorScheme.onSurface
                        : theme.colorScheme.error,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 30),
            _buildFinancialSummaryRow(
              context,
              'Revenus ce mois-ci',
              '${income.toStringAsFixed(2)} MAD',
              Icons.arrow_upward_rounded,
              Colors.green.shade600,
            ),
            const SizedBox(height: 10),
            _buildFinancialSummaryRow(
              context,
              'Dépenses ce mois-ci',
              '- ${expenses.toStringAsFixed(2)} MAD',
              Icons.arrow_downward_rounded,
              theme.colorScheme.error,
            ),
            const SizedBox(height: 20),
            Align(
              alignment: Alignment.bottomRight,
              child: Text(
                'Mise à jour: ${DateTime.now().day} ${['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin', 'Juil', 'Août', 'Sep', 'Oct', 'Nov', 'Déc'][DateTime.now().month - 1]} ${DateTime.now().year}',
                style: TextStyle(
                  fontSize: 12,
                  color: theme.colorScheme.onSurface.withOpacity(0.5),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget pour la section des objectifs financiers
class _FinancialGoalsSection extends StatelessWidget {
  final List<FinancialGoal> goals;

  const _FinancialGoalsSection({required this.goals});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Objectifs financiers',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 22,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 15),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: goals.length,
          itemBuilder: (context, index) {
            final goal = goals[index];
            final percent = goal.currentAmount / goal.targetAmount;
            return Card(
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      goal.name,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 10),
                    LinearPercentIndicator(
                      padding: const EdgeInsets.symmetric(horizontal: 0),
                      lineHeight: 12.0,
                      percent: percent > 1.0 ? 1.0 : percent,
                      backgroundColor: theme.colorScheme.onSurface.withOpacity(
                        0.1,
                      ),
                      progressColor: goal.color,
                      barRadius: const Radius.circular(6),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${goal.currentAmount.toStringAsFixed(2)} MAD',
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.colorScheme.onSurface.withOpacity(0.8),
                          ),
                        ),
                        Text(
                          '${goal.targetAmount.toStringAsFixed(2)} MAD',
                          style: TextStyle(
                            fontSize: 14,
                            color: theme.colorScheme.onSurface.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// Widget pour la section de répartition par catégorie
class _CategoryBreakdownSection extends StatelessWidget {
  final List<CategoryExpense> breakdown;

  const _CategoryBreakdownSection({required this.breakdown});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final double total = breakdown.fold(0.0, (sum, item) => sum + item.amount);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Répartition par catégorie',
          style: theme.textTheme.titleLarge?.copyWith(
            fontSize: 22,
            color: theme.colorScheme.onSurface,
          ),
        ),
        const SizedBox(height: 15),
        Card(
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Simulation du graphique à barres
                Row(
                  children: breakdown.map((e) {
                    final double percentage = e.amount / total;
                    return Expanded(
                      flex: (percentage * 100).round(),
                      child: Container(
                        height: 20,
                        margin: const EdgeInsets.symmetric(horizontal: 2),
                        decoration: BoxDecoration(
                          color: e.color,
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),
                // Légende du graphique (maintenant cliquable)
                Wrap(
                  spacing: 12.0,
                  runSpacing: 8.0,
                  children: breakdown.map((e) {
                    final percentage = (e.amount / total) * 100;
                    return InkWell(
                      onTap: () {
                        // Navigue vers la nouvelle page en passant le nom de la catégorie
                        Navigator.of(context).pushNamed(
                          '/category-expenses',
                          arguments: e.category,
                        );
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                color: e.color,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${e.category} (${percentage.toStringAsFixed(0)}%)',
                              style: TextStyle(
                                fontSize: 14,
                                color: theme.colorScheme.onSurface.withOpacity(
                                  0.8,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  final String text;
  const _PlaceholderPage({required this.text});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        text,
        style: TextStyle(
          fontSize: 24,
          color: Theme.of(context).colorScheme.onBackground.withOpacity(0.5),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}

Widget _buildFinancialSummaryRow(
  BuildContext context,
  String label,
  String amount,
  IconData icon,
  Color color,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Row(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
      Text(
        amount,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    ],
  );
}
