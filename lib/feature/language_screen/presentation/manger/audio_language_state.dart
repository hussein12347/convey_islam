part of 'audio_language_cubit.dart';

@immutable
sealed class AudioLanguageState {}

final class AudioInitial extends AudioLanguageState {}

final class AudioLoading extends AudioLanguageState {}

final class AudioLoaded extends AudioLanguageState {
  final List<AudioModel> audios;
  AudioLoaded({required this.audios});
}

final class AudioError extends AudioLanguageState {
  final String message;
  AudioError({required this.message});
}
