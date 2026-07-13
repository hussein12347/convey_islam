import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/audio_model.dart';
import '../../data/repos/audio_repo.dart';

part 'audio_language_state.dart';

class AudioLanguageCubit extends Cubit<AudioLanguageState> {
  final AudioRepo audioRepo;
  AudioLanguageCubit({required this.audioRepo}) : super(AudioInitial());

  Future<void> getAudios(String languageId) async {
    emit(AudioLoading());
    final result = await audioRepo.getAudios(languageId);
    result.fold(
          (failure) => emit(AudioError(message:failure.errMessage)),
          (audios) => emit(AudioLoaded(audios:audios)),
    );
  }
}
