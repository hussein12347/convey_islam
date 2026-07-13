part of 'texts_cubit.dart';

@immutable
sealed class TextsState {}

final class TextsInitial extends TextsState {}
final class TextsLoading extends TextsState {}

final class TextsLoaded extends TextsState {
  final List<TextModel> texts;
  TextsLoaded({required this.texts});
}

final class TextsError extends TextsState {
  final String message;
  TextsError({required this.message});
}

