import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../models/text_model.dart';

abstract class TextsRepo {
  Future<Either<Failure, List<TextModel>>> getTexts(String languageId);


}