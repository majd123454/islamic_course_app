import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/models/surat_detail_model.dart';
import '../../data/repositories/ayat_repository.dart';

part 'ayat_state.dart';

class AyatCubit extends Cubit<AyatState> {
  AyatCubit(this.repository) : super(AyatInitial());

  final AyatRepository repository;

  void getDetailSurat(int noSurat) async {
    emit(AyatLoading());
    try {
      final detail = await repository.getDetailSurat(noSurat);
      emit(AyatLoaded(detail: detail));
    } catch (e) {
      emit(AyatError(message: e.toString()));
    }
  }
}
