import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';
import 'package:convey_islam/feature/language_screen/data/models/youtube_model.dart';
import 'package:convey_islam/feature/language_screen/data/repos/youtube_repo.dart';
import 'package:dartz/dartz.dart';

class YoutubeRepoImpl implements YoutubeRepo {
  final ApiServices _api=ApiServices();
  @override
  Future<Either<Failure, List<YoutubeModel>>> getYoutube(String languageId) async {
   try {
     final result=await _api.getData(path: 'youtube?language_id=eq.$languageId&order=created_at.asc');

        final List<dynamic> data=result.data;
        final youtube=data.map((e) => YoutubeModel.fromJson(e)).toList();
        return Right(youtube);

   } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
   }


  }
}