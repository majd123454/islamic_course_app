
import '../api_service/api_service.dart';
import '../models/surat_model.dart';

class SuratRepository {
  final ApiService apiService;
  SuratRepository(this.apiService);

  Future<List<SuratModel>> getAllSurat() async {
    final data = await apiService.getAllSurat();
    return await List<SuratModel>.from(
      data.map((x) => SuratModel.fromJson(x)),
    ).toList();
  }
}
