import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:flutter_hive/models/task_model.dart';

class TaskController extends GetxController {
  late Box<Task> tasksBox;
  final tasks = <Task>[].obs;
  
  // متغيرات لفلترة المهام
  final selectedFilter = 'all'.obs;
  
  @override
  void onInit() {
    super.onInit();
    tasksBox = Hive.box<Task>('tasks');
    loadTasks();
  }

  void loadTasks() {
    tasks.value = tasksBox.values.toList();
  }

  List<Task> get filteredTasks {
    switch (selectedFilter.value) {
      case 'pending':
        return tasks.where((t) => !t.isCompleted).toList();
      case 'completed':
        return tasks.where((t) => t.isCompleted).toList();
      default:
        return tasks;
    }
  }

  void addTask(Task task) {
    tasksBox.put(task.id, task);
    loadTasks();
    Get.snackbar(
      'Success', 
      'Task added',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void updateTask(Task task) {
    tasksBox.put(task.id, task);
    loadTasks();
    Get.snackbar(
      'Success', 
      'Task updated',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void deleteTask(String id) {
    tasksBox.delete(id);
    loadTasks();
    Get.snackbar(
      'Success', 
      'Task deleted',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  void toggleComplete(String id) {
    final task = tasksBox.get(id);
    if (task != null) {
      task.isCompleted = !task.isCompleted;
      tasksBox.put(id, task);
      loadTasks();
    }
  }

  // الحصول على إحصائيات المهام
  int get totalTasks => tasks.length;
  int get completedTasks => tasks.where((t) => t.isCompleted).length;
  int get pendingTasks => tasks.where((t) => !t.isCompleted).length;
}