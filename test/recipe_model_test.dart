import 'package:chefs_shelf/Models/recipe_model.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('fromMap accepts a valid saved recipe', () {
    final recipe = RecipeModel.fromMap({
      'id': '123',
      'title': 'Receita',
      'imagePath': '',
      'category': 'Sobremesa',
      'area': 'Brasil',
      'tags': ['Rápida'],
      'ingredients': ['2 ovos'],
      'instructions': ['Misture os ingredientes'],
    });

    expect(recipe.id, '123');
    expect(recipe.imagePath, isNull);
    expect(recipe.tags, ['Rápida']);
  });

  test('fromMap ignores malformed optional list values', () {
    final recipe = RecipeModel.fromMap({
      'id': '123',
      'title': 'Receita',
      'tags': 'tag única',
      'ingredients': null,
      'instructions': null,
    });

    expect(recipe.tags, isEmpty);
    expect(recipe.ingredients, isEmpty);
    expect(recipe.instructions, isEmpty);
  });
}
