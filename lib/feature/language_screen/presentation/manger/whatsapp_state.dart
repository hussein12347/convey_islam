part of 'whatsapp_cubit.dart';

@immutable
sealed class WhatsappState {}

final class WhatsappInitial extends WhatsappState {}

final class WhatsappLoading extends WhatsappState {}

final class WhatsappLoaded extends WhatsappState {
  final List<WhatsappModel> whatsapp;
  WhatsappLoaded({required this.whatsapp});
}

final class WhatsappError extends WhatsappState {
  final String message;
  WhatsappError({required this.message});
}
