part of 'galleries_cubit.dart';

@immutable
sealed class GalleriesState {}

final class GalleriesInitial extends GalleriesState {}

final class GalleriesLoading extends GalleriesState {}

final class GalleriesLoaded extends GalleriesState {
  final List<GalleriesModel> galleriess;
  GalleriesLoaded({required this.galleriess});
}

final class GalleriesError extends GalleriesState {
  final String message;
  GalleriesError({required this.message});
}
