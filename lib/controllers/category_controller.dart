import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class CategoryController extends GetxController {
  final box = GetStorage();

  var categories = <String>[].obs;
  var selectedCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadCategories();
  }

  void loadCategories() {
    List? stored = box.read('categories');

    if (stored == null) {
      categories.value = ['Work', 'Personal', 'Shopping', 'Health'];
      box.write('categories', categories);
    } else {
      categories.value = List<String>.from(stored);
    }

    if (categories.isNotEmpty) {
      selectedCategory.value = categories.first;
    }
  }

  void addCategory(String name) {
    name = name.trim();
    if (name.isEmpty) return;

    if (!categories.contains(name)) {
      categories.add(name);
      box.write('categories', categories);
    }

    selectedCategory.value = name;
  }
}
