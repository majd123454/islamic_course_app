import 'package:adhan_dart/adhan_dart.dart';

abstract class PrayerTimesStates {}

class PrayerTimesInitial extends PrayerTimesStates {}

class PrayerTimesLoading extends PrayerTimesStates {}

class PrayerTimesLoaded extends PrayerTimesStates {
  final PrayerTimes prayerTimes;
  PrayerTimesLoaded({required this.prayerTimes});
}

class PrayerTimesError extends PrayerTimesStates {
  final String message;
  PrayerTimesError({required this.message});
}
