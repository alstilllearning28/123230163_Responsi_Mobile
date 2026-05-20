import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LibraryController extends GetxController {
  final box = Hive.box('library');
  var library = [].obs;

  @override
  void onInit() {
    loadLibrary();
    super.onInit();
  }

  void loadLibrary() {
    library.assignAll(box.values.toList());
  }

  void removeLibrary(int id) {
    box.delete(id);
    loadLibrary();
  }
}