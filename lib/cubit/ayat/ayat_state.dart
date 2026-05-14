part of 'ayat_cubit.dart';

abstract class AyatState {}

class AyatInitial extends AyatState {}

class AyatLoading extends AyatState {}

class AyatLoaded extends AyatState {
  final SuratDetailModel detail;
  AyatLoaded({required this.detail});
}

class AyatError extends AyatState {
  final String message;
  AyatError({required this.message});
}
