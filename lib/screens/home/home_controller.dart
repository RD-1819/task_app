// ignore_for_file: library_prefixes

import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../constants/app_constant.dart';
import '../../constants/app_strings.dart';
import '../../main.dart';
import '../../models/task_model.dart';

class HomeController extends GetxController {
  RxBool loading = false.obs;
  RxString filterValue = AppStrings.all.obs;
  RxString sortValue = 'None'.obs;
  RxList<TaskModel> tasks = <TaskModel>[].obs;
  List filterList = [
    AppStrings.all,
    AppStrings.completed,
    AppStrings.incomplete,
  ];
  List sortList = [
    AppStrings.none,
    AppStrings.due_date_new,
    AppStrings.due_date_old,
  ];

  getAllTasks() async {
    loading.value = true;

    await Future.delayed(const Duration(seconds: 1)).then((value) {
      final dateFormate = DateFormat(AppConst.date_formate);
      String data = storage.read(AppConst.TASKS) ?? '[]';
      tasks.value = taskModelFromJson(data);

      if (filterValue.value != AppStrings.all) {
        if (filterValue.value == AppStrings.completed) {
          tasks.value = tasks.where((task) => task.isCompleted!).toList();
        } else if (filterValue.value == AppStrings.incomplete) {
          tasks.value = tasks.where((task) => !task.isCompleted!).toList();
        }
      }

      if (sortValue.value != AppStrings.none) {
        if (sortValue.value == AppStrings.due_date_new) {
          tasks.sort((a, b) =>
              dateFormate.parse(b.date!).compareTo(dateFormate.parse(a.date!)));
        } else if (sortValue.value == AppStrings.due_date_old) {
          tasks.sort((a, b) =>
              dateFormate.parse(a.date!).compareTo(dateFormate.parse(b.date!)));
        }
      }
    });

    loading.value = false;
  }

  updateStatus(TaskModel task, bool isCompleted) async {
    loading.value = true;

    await Future.delayed(const Duration(seconds: 1)).then((value) async {
      String data = storage.read(AppConst.TASKS) ?? '[]';
      List<TaskModel> tasks = taskModelFromJson(data);
      int index = tasks.indexWhere((element) => element.id == task.id);

      if (index != -1) {
        tasks[index] = TaskModel(
          id: task.id,
          title: task.title,
          description: task.description,
          date: task.date,
          isCompleted: isCompleted,
        );
        storage.write(AppConst.TASKS, taskModelToJson(tasks));
        await getAllTasks();
      }
    });

    loading.value = false;
  }

  deleteTask(TaskModel task) async {
    loading.value = true;

    Get.back();
    await Future.delayed(const Duration(seconds: 1)).then((value) async {
      String data = storage.read(AppConst.TASKS) ?? '[]';
      List<TaskModel> tasks = taskModelFromJson(data);
      tasks.removeWhere((element) => element.id == task.id);
      storage.write(AppConst.TASKS, taskModelToJson(tasks));
      await getAllTasks();
    });

    loading.value = false;
  }
}
