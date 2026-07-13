import 'dart:developer';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';
import 'package:convey_islam/feature/languages/data/models/language_model.dart';
import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'lang_repo.dart';

class LangRepoImpl implements LangRepo {
  final ApiServices _api = ApiServices();

  @override
  Future<Either<Failure, List<LanguageModel>>> getAllLanguages({
    int limit = 15,
    int page = 0,
  }) async {
    try {
      int offset = limit * page;
      String path = 'languages?is_active=eq.true&order=created_at.asc&limit=$limit&offset=$offset';

      final response = await _api.getData(path: path);
      final languages = await _mapWithFavorites(response.data as List);

      return Right(languages);
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<LanguageModel>>> searchLanguages({
    int limit = 15,
    int page = 0,
    required String query,
  }) async {
    try {
      int offset = limit * page;
      final q = Uri.encodeComponent('*${query.trim()}*');

      String path = 'languages?is_active=eq.true&or=(title.ilike.$q,title_ar.ilike.$q)&order=created_at.asc&limit=$limit&offset=$offset';

      final response = await _api.getData(path: path);
      final languages = await _mapWithFavorites(response.data as List);

      return Right(languages);
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  Future<List<LanguageModel>> _mapWithFavorites(List data) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> favoriteLanguages = prefs.getStringList('favoriteLanguages') ?? [];

    return data.map((e) {
      final model = LanguageModel.fromJson(e);
      final isFav = favoriteLanguages.contains(model.id);
      return model.copyWith(isFavorite: isFav);
    }).toList();
  }

  @override
  Future<void> addToFavorites(String languageId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> favoriteLanguages = prefs.getStringList('favoriteLanguages') ?? [];

    if (!favoriteLanguages.contains(languageId)) {
      favoriteLanguages.add(languageId);
      await prefs.setStringList('favoriteLanguages', favoriteLanguages);
    }
  }

  @override
  Future<void> removeFromFavorites(String languageId) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> favoriteLanguages = prefs.getStringList('favoriteLanguages') ?? [];

    if (favoriteLanguages.contains(languageId)) {
      favoriteLanguages.remove(languageId);
      await prefs.setStringList('favoriteLanguages', favoriteLanguages);
    }
  }
  @override
  Future<Either<Failure, int>> getLanguagesCount() async {
    try {
      final count = await Supabase.instance.client
          .from('languages')
          .count(CountOption.exact)
          .eq('is_active', true);

      return Right(count);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
  @override
  Future<Either<Failure, List<LanguageModel>>> getFavoritesFromServer() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      final List<String> favoriteIds = prefs.getStringList('favoriteLanguages') ?? [];

      if (favoriteIds.isEmpty) {
        return const Right([]);
      }

      final idsString = favoriteIds.map((e) => '"$e"').join(',');
      final path = 'languages?is_active=eq.true&id=in.($idsString)&order=created_at.asc';

      final response = await _api.getData(path: path);

      final List<LanguageModel> languages = (response.data as List).map((e) {
        final model = LanguageModel.fromJson(e);
        return model.copyWith(isFavorite: true);
      }).toList();

      return Right(languages);
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}