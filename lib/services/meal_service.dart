import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class MealService {
  static const _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final response = await http.get(Uri.parse('$_baseUrl/categories.php'));
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (data['categories'] as List<dynamic>? ?? []);
    return list
        .map((item) => Category.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final uri = Uri.parse(
      '$_baseUrl/filter.php?c=${Uri.encodeComponent(category)}',
    );
    final response = await http.get(uri);
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (data['meals'] as List<dynamic>? ?? []);
    return list.map((item) => Meal.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<List<Meal>> searchMealsInCategory(
    String query,
    String category,
  ) async {
    final uri = Uri.parse(
      '$_baseUrl/search.php?s=${Uri.encodeComponent(query)}',
    );
    final response = await http.get(uri);
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (data['meals'] as List<dynamic>? ?? []);
    final normalizedCategory = category.toLowerCase();

    return list
        .where((item) {
          final map = item as Map<String, dynamic>;
          final resultCategory =
              map['strCategory']?.toString().toLowerCase() ?? '';
          return resultCategory.isEmpty ||
              resultCategory == normalizedCategory;
        })
        .map((item) => Meal.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<MealDetail> fetchMealDetail(String id) async {
    final response =
        await http.get(Uri.parse('$_baseUrl/lookup.php?i=${Uri.encodeComponent(id)}'));
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty) {
      throw Exception('Рецептот не е пронајден');
    }
    return MealDetail.fromJson(list.first as Map<String, dynamic>);
  }

  Future<MealDetail> fetchRandomMeal() async {
    final response = await http.get(Uri.parse('$_baseUrl/random.php'));
    _checkResponse(response);
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    final list = data['meals'] as List<dynamic>?;
    if (list == null || list.isEmpty) {
      throw Exception('Рандом рецепт не е достапен');
    }
    return MealDetail.fromJson(list.first as Map<String, dynamic>);
  }

  void _checkResponse(http.Response response) {
    if (response.statusCode != 200) {
      throw Exception('Серверска грешка (${response.statusCode})');
    }
  }
}
