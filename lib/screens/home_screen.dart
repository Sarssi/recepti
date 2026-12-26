import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal_detail.dart';
import '../services/meal_service.dart';
import '../widgets/category_card.dart';
import 'category_meals_screen.dart';
import 'meal_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MealService _service = MealService();
  final TextEditingController _searchController = TextEditingController();
  List<Category> _categories = [];
  List<Category> _filteredCategories = [];
  bool _loading = true;
  String? _error;
  bool _openingRandom = false;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final categories = await _service.fetchCategories();
      if (!mounted) return;
      setState(() {
        _categories = categories;
        _filteredCategories = categories;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _loading = false;
      });
    }
  }

  void _filterCategories(String query) {
    final normalized = query.trim().toLowerCase();
    setState(() {
      _filteredCategories = normalized.isEmpty
          ? _categories
          : _categories.where((category) {
              return category.name.toLowerCase().contains(normalized) ||
                  category.description.toLowerCase().contains(normalized);
            }).toList();
    });
  }

  Future<void> _openRandomMeal() async {
    setState(() => _openingRandom = true);
    try {
      final MealDetail meal = await _service.fetchRandomMeal();
      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => MealDetailScreen(meal: meal),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Не може да се вчита рецептот: $error')),
      );
    } finally {
      if (mounted) setState(() => _openingRandom = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TheMealDB рецепти'),
        actions: [
          IconButton(
            tooltip: 'Рандом рецепт',
            onPressed: _openingRandom ? null : _openRandomMeal,
            icon: _openingRandom
                ? const SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.shuffle),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? _ErrorView(message: _error!, onRetry: _loadCategories)
              : Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                      child: TextField(
                        controller: _searchController,
                        onChanged: _filterCategories,
                        decoration: InputDecoration(
                          hintText: 'Пребарај категории',
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: _searchController.text.isEmpty
                              ? null
                              : IconButton(
                                  onPressed: () {
                                    _searchController.clear();
                                    _filterCategories('');
                                  },
                                  icon: const Icon(Icons.clear),
                                ),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: _filteredCategories.isEmpty
                          ? const Center(child: Text('Нема пронајдени категории'))
                          : ListView.builder(
                              padding: const EdgeInsets.only(bottom: 16),
                              itemCount: _filteredCategories.length,
                              itemBuilder: (context, index) {
                                final category = _filteredCategories[index];
                                return CategoryCard(
                                  category: category,
                                  onTap: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute<void>(
                                        builder: (_) => CategoryMealsScreen(category: category),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                    ),
                  ],
                ),
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.cloud_off, size: 48),
            const SizedBox(height: 12),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Обиди се повторно'),
            ),
          ],
        ),
      ),
    );
  }
}
