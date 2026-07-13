import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/youtube_model.dart';

abstract class YoutubeRepo {
  Future<Either<Failure,List<YoutubeModel>>>getYoutube(String languageId);
}