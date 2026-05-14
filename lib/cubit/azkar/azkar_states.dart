
import '../../data/models/azkar_model.dart';

abstract class AzkarStates {}

class AzkarInitial extends AzkarStates {}

class AzkarLoading extends AzkarStates {}

class AzkarSuccess extends AzkarStates {
  final Azkar azkar;
  AzkarSuccess(this.azkar);
}

class AzkarCurrentZekr extends AzkarStates {
  final int index;
  final int repeat;
  AzkarCurrentZekr(this.index, this.repeat);
}

class AzkarFinished extends AzkarStates {}

class AzkarError extends AzkarStates {
  final String error;
  AzkarError(this.error);
}
