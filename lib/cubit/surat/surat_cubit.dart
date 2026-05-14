import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/surat_model.dart';
import '../../data/repositories/surat_repository.dart';

part 'surat_state.dart';

class SuratCubit extends Cubit<SuratState> {
  SuratCubit(this.repository) : super(SuratInitial());

  final SuratRepository repository;

  void getAllSurat() async {
    emit(SuratLoading());
    try {
      final data = await repository.getAllSurat();
      emit(SuratLoaded(listSurat: data));
    } catch (e) {
      emit(SuratError(message: e.toString()));
    }
  }
}
