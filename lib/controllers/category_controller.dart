import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:flutter_hive/models/category_model.dart';
import 'package:flutter_hive/controllers/task_controller.dart';

class CategoryController extends GetxController {
  late Box<Category> categoryBox;
  final categories = <Category>[].obs;

  @override
  void onInit() {
    super.onInit();
    categoryBox = Hive.box<Category>('categories');
    loadCategories();
  }

  void loadCategories() {
    categories.value = categoryBox.values.toList();
  }

  void addCategory(Category category) {
    categoryBox.put(category.id, category);
    loadCategories();
    Get.snackbar(
      'Success', 
      'Category added',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void updateCategory(Category category) {
    categoryBox.put(category.id, category);
    loadCategories();
    Get.snackbar(
      'Success', 
      'Category updated',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void deleteCategory(String id) {
    categoryBox.delete(id);
    loadCategories();
    Get.snackbar(
      'Success', 
      'Category deleted',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  Category? getCategoryById(String id) {
    return categoryBox.get(id);
  }

  int getTaskCountForCategory(String categoryId) {
    final taskController = Get.find<TaskController>();
    
    if (categoryId == 'all') {
      return taskController.totalTasks;
    }
    
    return taskController.tasks
        .where((task) => task.categoryId == categoryId)
        .length;
  }

  // الحصول على الألوان الافتراضية للفئات
  static List<int> get defaultColors => [
    0xFFE57373, // أحمر
    0xFF64B5F6, // أزرق
    0xFF81C784, // أخضر
    0xFFFFD54F, // أصفر
    0xFF9575CD, // بنفسجي
    0xFF4DB6AC, // تركواز
  ];
}