part of 'lang_cubit.dart';

@immutable
sealed class LangState {}

final class LangInitial extends LangState {}

final class LangLoading extends LangState {}

final class LangPaginationLoading extends LangState {
  final List<LanguageModel> languages;
  LangPaginationLoading({required this.languages});
}

final class LangLoaded extends LangState {
  final List<LanguageModel> languages;
  final bool hasReachedMax;
  final int totalCount;

  LangLoaded({
    required this.languages,
    this.hasReachedMax = false,
    this.totalCount = 0,
  });
}

final class LangError extends LangState {
  final String message;
  LangError({required this.message});
}