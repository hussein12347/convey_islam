import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/pdf_model.dart';
import '../../data/repos/pdf_repo.dart';

part 'pdf_state.dart';

class PdfCubit extends Cubit<PdfState> {
  final PdfRepo pdfRepo;
  PdfCubit({required this.pdfRepo}) : super(PdfInitial());

  Future<void> getPdfs(String languageId) async {
    emit(PdfLoading());
    final result = await pdfRepo.getPdfs(languageId);
    result.fold(
      (failure) => emit(PdfError(message:failure.errMessage)),
      (pdfs) => emit(PdfLoaded(pdfs:pdfs)),
    );
  }
}
