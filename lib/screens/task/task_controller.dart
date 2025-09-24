import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../constants/app_constant.dart';
import '../../constants/app_strings.dart';
import '../../main.dart';
import '../../models/task_model.dart';
import '../../widgets/app_snackbar.dart';
import '../home/home_controller.dart';

class TaskController extends GetxController {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();
  RxBool loading = false.obs;

  setData(TaskModel task) {
    titleController.text = task.title!;
    descriptionController.text = task.description!;
    dateController.text = task.date!;
  }

  addTask() async {
    loading.value = true;

    await Future.delayed(const Duration(seconds: 1)).then((value) async {
      String data = storage.read(AppConst.TASKS) ?? '[]';
      List<TaskModel> tasks = taskModelFromJson(data);
      tasks.add(TaskModel(
        id: DateTime.now().toString(),
        title: titleController.text,
        description: descriptionController.text,
        date: dateController.text,
        isCompleted: false,
      ));
      storage.write(AppConst.TASKS, taskModelToJson(tasks));
      await Get.find<HomeController>().getAllTasks();
      Get.back();
    });

    loading.value = false;
  }

  editTask(TaskModel task) async {
    loading.value = true;

    await Future.delayed(const Duration(seconds: 1)).then((value) async {
      String data = storage.read(AppConst.TASKS) ?? '[]';
      List<TaskModel> tasks = taskModelFromJson(data);
      int index = tasks.indexWhere((element) => element.id == task.id);

      if (index != -1) {
        tasks[index] = TaskModel(
          id: task.id,
          title: titleController.text,
          description: descriptionController.text,
          date: dateController.text,
          isCompleted: task.isCompleted,
        );
        storage.write(AppConst.TASKS, taskModelToJson(tasks));
        await Get.find<HomeController>().getAllTasks();
        Get.back();
      } else {
        appSnackbar(
          error: true,
          content: AppStrings.task_not_found,
        );
      }
    });

    loading.value = false;
  }

  validation(GlobalKey<FormState> formKey) {
    formKey.currentState!.validate();

    if (titleController.text.isEmpty) {
      appSnackbar(
        error: true,
        content: AppStrings.please_enter_title,
      );

      return false;
    } else if (descriptionController.text.isEmpty) {
      appSnackbar(
        error: true,
        content: AppStrings.please_enter_description,
      );

      return false;
    } else if (dateController.text.isEmpty) {
      appSnackbar(
        error: true,
        content: AppStrings.please_select_date,
      );

      return false;
    }
    return true;
  }

  clear() {
    titleController.clear();
    descriptionController.clear();
    dateController.clear();
  }
}
