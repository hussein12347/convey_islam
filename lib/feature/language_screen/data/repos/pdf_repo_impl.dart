import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';
import 'package:convey_islam/feature/language_screen/data/models/pdf_model.dart';
import 'package:convey_islam/feature/language_screen/data/repos/pdf_repo.dart';
import 'package:dartz/dartz.dart';

class PdfRepoImpl implements PdfRepo {
  final ApiServices _api=ApiServices();
  @override
  Future<Either<Failure, List<PdfModel>>> getPdfs(String languageId) async {
   try {
     final result=await _api.getData(path: 'pdfs?language_id=eq.$languageId&order=created_at.asc');

        final List<dynamic> data=result.data;
        final pdfs=data.map((e) => PdfModel.fromJson(e)).toList();
        return Right(pdfs);

   } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
   }


  }
}