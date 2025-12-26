import 'package:recipe_app_flutter/data/models/recipes/recipes_review_model.dart';
import 'package:recipe_app_flutter/data/repositories/recipe_repository.dart';
import 'package:flutter/cupertino.dart';

class RecipesReviewViewModel extends ChangeNotifier {
  final RecipeRepository _recipesRepo;

  RecipesReviewViewModel({required int id, required RecipeRepository recipesRepo}) : _recipesRepo = recipesRepo {
    fetchRecipesReview(id);
  }

  bool isReviewLoading = false;
  String? reviewError;
  RecipesReviewModel? recipesReview;

  Future<void> fetchRecipesReview(int id) async {
    isReviewLoading = true;
    notifyListeners();
    var result = await _recipesRepo.getRecipeReview(id: id);
    result.fold((exception) => reviewError = exception.toString(), (value) => recipesReview = value);
    isReviewLoading = false;
    notifyListeners();
  }
}
