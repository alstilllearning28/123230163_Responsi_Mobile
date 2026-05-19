import 'package:get/get.dart';
import '../models/show_model.dart';
import '../services/api_service.dart';

class DetailController extends GetxController {
  var show = Rx<Show?>(null);
  var isLoading = false.obs;
  var error = ''.obs;

  Future<void> fetchShowDetail(int showId) async {
    try {
      isLoading(true);
      error('');
      final apiService = ApiService();
      final showData = await apiService.getShowDetail(showId);
       // show(showData);
    } catch (e) {
      error(e.toString());
    } finally {
      isLoading(false);
    }
  }
}
