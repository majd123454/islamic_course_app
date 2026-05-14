part of 'surat_cubit.dart';

abstract class SuratState {}

class SuratInitial extends SuratState {}

class SuratLoading extends SuratState {}

class SuratLoaded extends SuratState {
  final List<SuratModel> listSurat;
  SuratLoaded({required this.listSurat});
}

class SuratError extends SuratState {
  final String message;
  SuratError({required this.message});
}
