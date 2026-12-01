import 'package:chefs_shelf/Models/recipe_model.dart';
import 'package:chefs_shelf/Services/mealdb_service.dart';
import 'package:flutter/foundation.dart';

class RecipeSearchController extends ChangeNotifier {
  List<RecipeModel> recipes = [];
  bool isLoading = false;
  String? errorMessage;
  bool hasSearched = false;
  bool _disposed = false;

  Future<void> search(String query) async {
    final searchTerm = query.trim();
    if (isLoading || searchTerm.isEmpty) return;
    isLoading = true;
    errorMessage = null;
    hasSearched = true;
    notifyListeners();

    try {
      recipes = await MealdbService.searchRecipes(searchTerm);
    } catch (_) {
      recipes = [];
      errorMessage = 'Não foi possível buscar receitas. Verifique sua conexão.';
    } finally {
      isLoading = false;
      if (!_disposed) notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
