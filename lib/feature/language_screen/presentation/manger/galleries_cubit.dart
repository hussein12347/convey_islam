import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/galleries_model.dart';
import '../../data/repos/galleries_repo.dart';

part 'galleries_state.dart';

class GalleriesCubit extends Cubit<GalleriesState> {
  final GalleriesRepo galleriesRepo;
  GalleriesCubit({required this.galleriesRepo}) : super(GalleriesInitial());

  Future<void> getGalleries(String languageId) async {
    emit(GalleriesLoading());
    final result = await galleriesRepo.getGalleries(languageId);
    result.fold(
      (failure) => emit(GalleriesError(message:failure.errMessage)),
      (galleries) => emit(GalleriesLoaded(galleriess:galleries)),
    );
  }
}
