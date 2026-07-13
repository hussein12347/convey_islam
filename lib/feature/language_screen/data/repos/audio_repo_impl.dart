import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';
import 'package:convey_islam/feature/language_screen/data/models/audio_model.dart';
import 'package:convey_islam/feature/language_screen/data/repos/audio_repo.dart';
import 'package:dartz/dartz.dart';

class AudioRepoImpl implements AudioRepo {
  final ApiServices _api=ApiServices();
  @override
  Future<Either<Failure, List<AudioModel>>> getAudios(String languageId) async {
   try {
     final result=await _api.getData(path: 'audios?language_id=eq.$languageId&order=created_at.asc');

        final List<dynamic> data=result.data;
        final audios=data.map((e) => AudioModel.fromJson(e)).toList();
        return Right(audios);

   } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
   }


  }
}