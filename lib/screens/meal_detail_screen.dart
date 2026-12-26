import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/meal_detail.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key, required this.meal});

  final MealDetail meal;

  Future<void> _openYoutube() async {
    final uri = Uri.tryParse(meal.youtube);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: ListView(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(meal.thumbnail, fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if (meal.category.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.category, size: 18),
                        label: Text(meal.category),
                      ),
                    if (meal.area.isNotEmpty)
                      Chip(
                        avatar: const Icon(Icons.public, size: 18),
                        label: Text(meal.area),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Состојки',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                for (final ingredient in meal.ingredients)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('• ', style: TextStyle(fontSize: 18)),
                        Expanded(child: Text(ingredient)),
                      ],
                    ),
                  ),
                const SizedBox(height: 20),
                Text(
                  'Инструкции',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(meal.instructions),
                if (meal.youtube.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _openYoutube,
                    icon: const Icon(Icons.play_circle_outline),
                    label: const Text('Гледај на YouTube'),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
