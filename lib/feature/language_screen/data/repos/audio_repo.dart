import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/audio_model.dart';
import '../models/pdf_model.dart';

abstract class AudioRepo {
  Future<Either<Failure,List<AudioModel>>>getAudios(String languageId);
}