import 'package:dartz/dartz.dart';

import '../../../../core/errors/failures.dart';
import '../models/whatsapp_model.dart';

abstract class WhatsappRepo {
  Future<Either<Failure,List<WhatsappModel>>>getWhatsapp(String languageId);
}