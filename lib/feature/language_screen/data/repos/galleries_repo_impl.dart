import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';
import 'package:convey_islam/feature/language_screen/data/models/galleries_model.dart';
import 'package:convey_islam/feature/language_screen/data/repos/galleries_repo.dart';
import 'package:dartz/dartz.dart';

class GalleriesRepoImpl implements GalleriesRepo {
  final ApiServices _api=ApiServices();
  @override
  Future<Either<Failure, List<GalleriesModel>>> getGalleries(String languageId) async {
   try {
     final result=await _api.getData(path: 'galleries?language_id=eq.$languageId&order=created_at.asc');

        final List<dynamic> data=result.data;
        final galleriess=data.map((e) => GalleriesModel.fromJson(e)).toList();
        return Right(galleriess);

   } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
   }


  }
}