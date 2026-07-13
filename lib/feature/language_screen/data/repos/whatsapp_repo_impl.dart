import 'package:convey_islam/core/errors/failures.dart';
import 'package:convey_islam/core/utils/api_services.dart';
import 'package:convey_islam/feature/language_screen/data/models/whatsapp_model.dart';
import 'package:convey_islam/feature/language_screen/data/repos/whatsapp_repo.dart';
import 'package:dartz/dartz.dart';

class WhatsappRepoImpl implements WhatsappRepo {
  final ApiServices _api=ApiServices();
  @override
  Future<Either<Failure, List<WhatsappModel>>> getWhatsapp(String languageId) async {
   try {
     final result=await _api.getData(path: 'whatsapp?language_id=eq.$languageId&order=created_at.asc');

        final List<dynamic> data=result.data;
        final whatsapp=data.map((e) => WhatsappModel.fromJson(e)).toList();
        return Right(whatsapp);

   } on Exception catch (e) {
      return Left(ServerFailure(e.toString()));
   }


  }
}