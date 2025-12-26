import 'package:recipe_app_flutter/core/client.dart';
import 'package:recipe_app_flutter/core/utils/result.dart';
import 'package:recipe_app_flutter/data/models/onboarding/onboarding_model.dart';

class OnboardingRepository {
  final ApiClient _client;

  OnboardingRepository({required ApiClient client}) : _client = client;

  Future<Result<List<OnboardingModel>>> getAll() async {
    final respond = await _client.get<List>('/onboarding/list');
    return respond.fold(
      (error) => Result.error(error),
      (success) => Result.ok(success.map((x) => OnboardingModel.fromJson(x)).toList()),
    );
  }
}
