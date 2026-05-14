import 'package:adhan_dart/adhan_dart.dart';

class PrayerTimesRepository {
  PrayerTimes getPrayerTimes({
    required double latitude,
    required double longitude,
    required DateTime date,
  }) {
    final coordinates = Coordinates(latitude, longitude);
    final params = CalculationMethodParameters.ummAlQura();
    params.madhab = Madhab.shafi;
    return PrayerTimes(
      coordinates: coordinates,
      date: date,
      calculationParameters: params,
    );
  }
}
