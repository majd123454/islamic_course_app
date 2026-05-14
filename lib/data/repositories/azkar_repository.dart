
import '../api_service/api_service.dart';
import '../models/azkar_model.dart';

class AzkarRepository {
  final ApiService apiService;

  AzkarRepository({required this.apiService});

  Future<Azkar> getAllZekr() async {
    final result = await apiService.getAllZekr();
    print(Azkar.fromJson(result));
    return Azkar.fromJson(result);
  }
}
