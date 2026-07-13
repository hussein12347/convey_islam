import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

import '../../data/models/quote_model.dart';
import '../../data/repos/quotes_repo.dart';

part 'quotes_state.dart';

class QuotesCubit extends Cubit<QuotesState> {
  final QuotesRepo quotesRepo;
  QuotesCubit({required this.quotesRepo}) : super(QuotesInitial());

  Future<void> getQuotes(String languageId) async {
    emit(QuotesLoading());
    final result = await quotesRepo.getQuotes(languageId);
    result.fold(
      (failure) => emit(QuotesError(message:failure.errMessage)),
      (quotes) => emit(QuotesLoaded(quotes:quotes)),
    );
  }
}
