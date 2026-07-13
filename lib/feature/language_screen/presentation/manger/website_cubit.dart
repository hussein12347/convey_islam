import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/website_model.dart';
import '../../data/repos/website_repo.dart';

part 'website_state.dart';

class WebsiteCubit extends Cubit<WebsiteState> {
  final WebsiteRepo websiteRepo;
  WebsiteCubit({required this.websiteRepo}) : super(WebsiteInitial());

  Future<void> getWebsites(String languageId) async {
    emit(WebsiteLoading());
    final result = await websiteRepo.getWebsites(languageId);
    result.fold(
      (failure) => emit(WebsiteError(message:failure.errMessage)),
      (websites) => emit(WebsiteLoaded(websites:websites)),
    );
  }
}
