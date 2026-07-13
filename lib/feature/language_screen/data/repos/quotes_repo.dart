import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';

import '../models/quote_model.dart';

abstract class QuotesRepo {
  Future<Either<Failure,List<QuoteModel>>>getQuotes(String languageId);
}