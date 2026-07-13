import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/galleries_model.dart';

abstract class GalleriesRepo {
  Future<Either<Failure,List<GalleriesModel>>>getGalleries(String languageId);
}