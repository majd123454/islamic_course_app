import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:islamic_course_app/cubit/prayer_times/prayer_times_states.dart';

import '../../data/repositories/prayer_times_repository.dart';

class PrayerTimesCubit extends Cubit<PrayerTimesStates> {
  final PrayerTimesRepository repository;

  PrayerTimesCubit({required this.repository}) : super(PrayerTimesInitial());

  void getPrayerTimes(double latitude, double longitude) {
    emit(PrayerTimesLoading());
    try {
      final prayerTimes = repository.getPrayerTimes(
        latitude: latitude,
        longitude: longitude,
        date: DateTime.now(),
      );
      emit(PrayerTimesLoaded(prayerTimes: prayerTimes));
    } catch (e) {
      emit(PrayerTimesError(message: e.toString()));
    }
  }
}
