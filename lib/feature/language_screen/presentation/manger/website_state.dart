part of 'website_cubit.dart';

@immutable
sealed class WebsiteState {}

final class WebsiteInitial extends WebsiteState {}

final class WebsiteLoading extends WebsiteState {}

final class WebsiteLoaded extends WebsiteState {
  final List<WebsiteModel> websites;
  WebsiteLoaded({required this.websites});
}

final class WebsiteError extends WebsiteState {
  final String message;
  WebsiteError({required this.message});
}
