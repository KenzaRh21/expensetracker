import 'package:flutter/material.dart';

// Définition des catégories de dépenses avec leurs noms et icônes
class Category {
  final String name;
  final IconData icon;

  const Category({required this.name, required this.icon});
}

// Liste des catégories disponibles
const List<Category> availableCategories = [
  Category(name: 'Nourriture', icon: Icons.fastfood_rounded),
  Category(name: 'Transport', icon: Icons.commute_rounded),
  Category(name: 'Shopping', icon: Icons.shopping_bag_rounded),
  Category(name: 'Logement', icon: Icons.home_rounded),
  Category(name: 'Loisirs', icon: Icons.movie_filter_rounded),
  Category(name: 'Santé', icon: Icons.local_hospital_rounded),
  Category(name: 'Éducation', icon: Icons.school_rounded),
  Category(name: 'Autres', icon: Icons.category_rounded),
];

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  // Contrôleurs pour les champs de texte
  final _titleController = TextEditingController();
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();

  // Variables d'état
  Category? _selectedCategory;
  DateTime? _selectedDate;

  // Clé pour la validation du formulaire
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _titleController.dispose();
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  // Affiche le sélecteur de date
  Future<void> _presentDatePicker() async {
    final now = DateTime.now();
    final firstDate = DateTime(now.year - 1, now.month, now.day);
    final pickedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: firstDate,
      lastDate: now,
    );
    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  // Soumet le formulaire
  void _submitExpense() {
    if (_formKey.currentState!.validate() &&
        _selectedCategory != null &&
        _selectedDate != null) {
      // Le formulaire est valide, on peut soumettre les données
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Dépense ajoutée avec succès !')),
      );
      Navigator.of(context).pop();
    } else {
      // Affiche une erreur si la catégorie ou la date n'est pas sélectionnée
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Veuillez remplir tous les champs obligatoires.',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ajouter une Dépense',
          style: theme.appBarTheme.titleTextStyle,
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Champ de saisie pour le titre
              TextFormField(
                controller: _titleController,
                style: theme.textTheme.titleMedium,
                decoration: InputDecoration(
                  labelText: 'Titre de la dépense',
                  hintText: 'Ex: Café, courses...',
                  prefixIcon: const Icon(Icons.edit_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Veuillez entrer un titre.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              // Champ de saisie pour le montant
              TextFormField(
                controller: _amountController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                style: theme.textTheme.titleMedium,
                decoration: InputDecoration(
                  labelText: 'Montant (MAD)',
                  hintText: '45.50',
                  prefixIcon: const Icon(Icons.attach_money_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                validator: (value) {
                  final enteredAmount = double.tryParse(value ?? '');
                  if (enteredAmount == null || enteredAmount <= 0) {
                    return 'Veuillez entrer un montant valide.';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              // Sélecteur de date
              ListTile(
                leading: Icon(
                  Icons.calendar_today_rounded,
                  color: theme.colorScheme.secondary,
                ),
                title: Text(
                  _selectedDate == null
                      ? 'Sélectionner une date'
                      : 'Date: ${_selectedDate!.day.toString().padLeft(2, '0')}/${_selectedDate!.month.toString().padLeft(2, '0')}/${_selectedDate!.year}',
                  style: theme.textTheme.titleMedium,
                ),
                trailing: const Icon(Icons.keyboard_arrow_down_rounded),
                onTap: _presentDatePicker,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8),
              ),
              const SizedBox(height: 20),
              // Sélecteur de catégorie
              Text('Catégorie', style: theme.textTheme.titleLarge),
              const SizedBox(height: 10),
              Wrap(
                spacing: 12.0,
                runSpacing: 12.0,
                children: availableCategories.map((category) {
                  final isSelected = _selectedCategory == category;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedCategory = category;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.colorScheme.secondary
                            : theme.colorScheme.surface.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected
                              ? theme.colorScheme.secondary
                              : theme.colorScheme.onSurface.withOpacity(0.1),
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            category.icon,
                            color: isSelected
                                ? theme.colorScheme.onSecondary
                                : theme.colorScheme.onSurface,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            category.name,
                            style: TextStyle(
                              color: isSelected
                                  ? theme.colorScheme.onSecondary
                                  : theme.colorScheme.onSurface,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              // Champ de saisie pour les notes (optionnel)
              TextFormField(
                controller: _noteController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Notes (optionnel)',
                  hintText: 'Ajouter des détails...',
                  prefixIcon: const Icon(Icons.notes_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
      // Bouton flottant pour sauvegarder
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _submitExpense,
        label: const Text('Sauvegarder', style: TextStyle(fontSize: 18)),
        icon: const Icon(Icons.save_rounded, size: 28),
        backgroundColor: theme.colorScheme.secondary,
        foregroundColor: theme.colorScheme.onSecondary,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
