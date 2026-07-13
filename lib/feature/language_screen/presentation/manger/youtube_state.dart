part of 'youtube_cubit.dart';

@immutable
sealed class YoutubeState {}

final class YoutubeInitial extends YoutubeState {}

final class YoutubeLoading extends YoutubeState {}

final class YoutubeLoaded extends YoutubeState {
  final List<YoutubeModel> youtube;
  YoutubeLoaded({required this.youtube});
}

final class YoutubeError extends YoutubeState {
  final String message;
  YoutubeError({required this.message});
}
