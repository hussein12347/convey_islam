import 'dart:developer';

import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/utils/api_services.dart';
import '../models/text_model.dart';
import 'texts_repo.dart';

class TextsRepoImpl implements TextsRepo {
  final ApiServices _api = ApiServices();

  @override
  Future<Either<Failure, List<TextModel>>> getTexts(String languageId) async {
    try {
      final result = await _api.getData(path: 'texts?language_id=eq.$languageId&order=created_at.asc');
      final List<dynamic> data = result.data;
      final texts = data.map((e) => TextModel.fromJson(e)).toList();
      return Right(texts);
    } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

}