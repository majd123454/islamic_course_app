
import '../api_service/api_service.dart';
import '../models/surat_detail_model.dart';

class AyatRepository {
  final ApiService apiService;
  AyatRepository(this.apiService);

  Future<SuratDetailModel> getDetailSurat(int nomorSurat) async {
    final data = SuratDetailModel.fromJson(
      await apiService.getDetailSurat(nomorSurat),
    );
    return data;
  }
}
