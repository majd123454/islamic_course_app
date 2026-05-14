import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/models/azkar_model.dart';
import '../../data/repositories/azkar_repository.dart';
import 'azkar_states.dart';

class AzkarCubit extends Cubit<AzkarStates> {
  final AzkarRepository azkarRepository;
  Azkar? azkar;
  int currentIndex = 0;
  int currentRepeat = 0;

  AzkarCubit({required this.azkarRepository}) : super(AzkarInitial());

  void getAllAzkar() async {
    emit(AzkarLoading());
    try {
      final result = await azkarRepository.getAllZekr();
      azkar = result;
      emit(AzkarSuccess(result));
      if (result.contents.isNotEmpty) {
        currentIndex = 0;
        currentRepeat = result.contents[0].repeat;
        emit(AzkarCurrentZekr(currentIndex, currentRepeat));
      }
    } catch (e) {
      emit(AzkarError("Error : ${e}"));
    }
  }

  void nextZekr() {
    if (azkar == null) return;
    if (currentRepeat > 1) {
      currentRepeat--;
    } else {
      currentIndex++;
      if (currentIndex < azkar!.contents.length) {
        currentRepeat = azkar!.contents[currentIndex].repeat;
      } else {
        emit(AzkarFinished());
        return;
      }
    }
    emit(AzkarCurrentZekr(currentIndex, currentRepeat));
  }
}
