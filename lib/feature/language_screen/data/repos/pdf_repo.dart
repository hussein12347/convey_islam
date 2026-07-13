import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/pdf_model.dart';

abstract class PdfRepo {
  Future<Either<Failure,List<PdfModel>>>getPdfs(String languageId);
}