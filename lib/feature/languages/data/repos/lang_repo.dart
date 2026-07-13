import '../../../../core/errors/failures.dart';
import '../models/language_model.dart';
import 'package:dartz/dartz.dart';

abstract class LangRepo {
  Future<Either<Failure, List<LanguageModel>>> getAllLanguages({
    int limit = 15,
    int page = 0,
  });

  Future<Either<Failure, List<LanguageModel>>> searchLanguages({
    int limit = 15,
    int page = 0,
    required String query,
  });

  Future<Either<Failure, List<LanguageModel>>> getFavoritesFromServer();
  Future<Either<Failure, int>> getLanguagesCount();
  Future<void> addToFavorites(String languageId);
  Future<void> removeFromFavorites(String languageId);
}