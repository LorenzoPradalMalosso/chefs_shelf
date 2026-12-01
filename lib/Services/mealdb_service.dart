import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:chefs_shelf/Models/recipe_model.dart';

class MealdbService {
  static Future<List<RecipeModel>> searchRecipes(String query) async {
    final searchTerm = query.trim();
    final response = await http
        .get(
          Uri.https('www.themealdb.com', '/api/json/v1/1/search.php', {
            's': searchTerm,
          }),
          headers: const {'Accept': 'application/json'},
        )
        .timeout(const Duration(seconds: 20));

    if (response.statusCode != 200) {
      throw Exception('Não foi possível buscar receitas.');
    }

    final decodedBody = jsonDecode(response.body);
    if (decodedBody is! Map<String, dynamic>) {
      throw const FormatException('Resposta inválida da TheMealDB.');
    }
    final meals = decodedBody['meals'];
    if (meals == null) return [];
    if (meals is! List) {
      throw const FormatException('Lista de receitas inválida.');
    }
    return meals
        .whereType<Map>()
        .map((meal) => RecipeModel.fromMealDb(Map<String, dynamic>.from(meal)))
        .toList();
  }
}
