import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/youtube_model.dart';
import '../../data/repos/youtube_repo.dart';

part 'youtube_state.dart';

class YoutubeCubit extends Cubit<YoutubeState> {
  final YoutubeRepo youtubeRepo;
  YoutubeCubit({required this.youtubeRepo}) : super(YoutubeInitial());

  Future<void> getYoutube(String languageId) async {
    emit(YoutubeLoading());
    final result = await youtubeRepo.getYoutube(languageId);
    result.fold(
      (failure) => emit(YoutubeError(message:failure.errMessage)),
      (youtube) => emit(YoutubeLoaded(youtube:youtube)),
    );
  }
}
