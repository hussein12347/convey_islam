import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';
import 'package:convey_islam/feature/language_screen/data/models/website_model.dart';
import 'package:convey_islam/feature/language_screen/data/repos/website_repo.dart';
import 'package:dartz/dartz.dart';

class WebsiteRepoImpl implements WebsiteRepo {
  final ApiServices _api=ApiServices();
  @override
  Future<Either<Failure, List<WebsiteModel>>> getWebsites(String languageId) async {
   try {
     final result=await _api.getData(path: 'websites?language_id=eq.$languageId&order=created_at.asc');

        final List<dynamic> data=result.data;
        final websites=data.map((e) => WebsiteModel.fromJson(e)).toList();
        return Right(websites);

   } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
   }


  }
}