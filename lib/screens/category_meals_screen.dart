import 'package:flutter/material.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';
import '../services/meal_service.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class CategoryMealsScreen extends StatefulWidget {
  const CategoryMealsScreen({super.key, required this.category});

  final Category category;

  @override
  State<CategoryMealsScreen> createState() => _CategoryMealsScreenState();
}

class _CategoryMealsScreenState extends State<CategoryMealsScreen> {
  final MealService _service = MealService();
  final TextEditingController _searchController = TextEditingController();
  List<Meal> _meals = [];
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMeals();
  }

  Future<void> _loadMeals({String query = ''}) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final meals = query.isEmpty
          ? await _service.fetchMealsByCategory(widget.category.name)
          : await _service.searchMealsInCategory(query, widget.category.name);
      if (!mounted) return;
      setState(() {
        _meals = meals;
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

  Future<void> _openMeal(Meal meal) async {
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
    try {
      final MealDetail detail = await _service.fetchMealDetail(meal.id);
      if (!mounted) return;
      Navigator.of(context).pop();
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => MealDetailScreen(meal: detail),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Не може да се отвори рецептот: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category.name)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              controller: _searchController,
              onSubmitted: (value) => _loadMeals(query: value.trim()),
              decoration: InputDecoration(
                hintText: 'Пребарај јадења',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isEmpty
                    ? null
                    : IconButton(
                        onPressed: () {
                          _searchController.clear();
                          _loadMeals();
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
            child: _loading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.cloud_off, size: 48),
                              const SizedBox(height: 12),
                              Text(_error!, textAlign: TextAlign.center),
                              FilledButton(
                                onPressed: () => _loadMeals(
                                  query: _searchController.text.trim(),
                                ),
                                child: const Text('Обиди се повторно'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : _meals.isEmpty
                        ? const Center(child: Text('Нема пронајдени јадења'))
                        : GridView.builder(
                            padding: const EdgeInsets.all(12),
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: 220,
                              mainAxisSpacing: 10,
                              crossAxisSpacing: 10,
                              childAspectRatio: 0.78,
                            ),
                            itemCount: _meals.length,
                            itemBuilder: (context, index) {
                              final meal = _meals[index];
                              return MealCard(
                                meal: meal,
                                onTap: () => _openMeal(meal),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}
