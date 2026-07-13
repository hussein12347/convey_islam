import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';

import 'package:convey_islam/feature/language_screen/data/repos/quotes_repo.dart';
import 'package:dartz/dartz.dart';

import '../models/quote_model.dart';

class QuotesRepoImpl implements QuotesRepo {
  final ApiServices _api=ApiServices();
  @override
  Future<Either<Failure, List<QuoteModel>>> getQuotes(String languageId) async {
   try {
     final result=await _api.getData(path: 'quotes?language_id=eq.$languageId&order=created_at.asc');

        final List<dynamic> data=result.data;
        final quotess=data.map((e) => QuoteModel.fromJson(e)).toList();
        return Right(quotess);

   } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
   }


  }
}