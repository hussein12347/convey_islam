import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/website_model.dart';

abstract class WebsiteRepo {
  Future<Either<Failure,List<WebsiteModel>>>getWebsites(String languageId);
}