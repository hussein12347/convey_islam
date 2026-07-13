import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/whatsapp_model.dart';
import '../../data/repos/whatsapp_repo.dart';

part 'whatsapp_state.dart';

class WhatsappCubit extends Cubit<WhatsappState> {
  final WhatsappRepo whatsappRepo;
  WhatsappCubit({required this.whatsappRepo}) : super(WhatsappInitial());

  Future<void> getWhatsapp(String languageId) async {
    emit(WhatsappLoading());
    final result = await whatsappRepo.getWhatsapp(languageId);
    result.fold(
      (failure) => emit(WhatsappError(message:failure.errMessage)),
      (whatsapp) => emit(WhatsappLoaded(whatsapp:whatsapp)),
    );
  }
}
