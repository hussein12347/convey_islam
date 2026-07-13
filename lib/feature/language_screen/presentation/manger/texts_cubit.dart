import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../data/models/text_model.dart';
import '../../data/repos/texts_repo.dart';

part 'texts_state.dart';

class TextsCubit extends Cubit<TextsState> {
  final TextsRepo textsRepo;
  TextsCubit({required this.textsRepo}) : super(TextsInitial());

  Future<void> getTexts(String languageId) async {
    emit(TextsLoading());
    final result = await textsRepo.getTexts(languageId);
    result.fold(
          (failure) => emit(TextsError(message: failure.errMessage)),
          (texts) => emit(TextsLoaded(texts: texts)),
    );
  }


}