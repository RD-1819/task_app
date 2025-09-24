// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../models/task_model.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_loader.dart';
import '../../widgets/app_text.dart';
import '../../widgets/app_text_field.dart';
import 'task_controller.dart';

class TaskScreen extends StatefulWidget {
  TaskModel? task;
  bool isEdit;

  TaskScreen({
    super.key,
    this.task,
    this.isEdit = false,
  });

  @override
  State<TaskScreen> createState() => _TaskScreenState();
}

class _TaskScreenState extends State<TaskScreen> {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TaskController taskController = Get.put(TaskController());

  @override
  void initState() {
    if (widget.isEdit && widget.task != null) {
      taskController.setData(widget.task!);
    }

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        centerTitle: true,
        title: appText(
          widget.isEdit ? AppStrings.edit_task : AppStrings.add_task,
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Obx(
        () => Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20.h),
                      Center(
                        child: appText(
                          widget.isEdit
                              ? AppStrings.edit_task_details
                              : AppStrings.add_task_details,
                          color: AppColors.appBarColor.withOpacity(0.6),
                          fontSize: 26.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 30.h),
                      appText(
                        AppStrings.title,
                        color: AppColors.black,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 5.h),
                      appTextField(
                        controller: taskController.titleController,
                        prefix: Icons.title,
                        hintText: AppStrings.enter_title,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15.h),
                      appText(
                        AppStrings.description,
                        color: AppColors.black,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 5.h),
                      appTextField(
                        controller: taskController.descriptionController,
                        hintText: AppStrings.enter_description,
                        textInputAction: TextInputAction.newline,
                        prefixWidth: 15.w,
                        suffixWidth: 10.w,
                        minLines: 5,
                        maxLines: null,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15.h),
                      appText(
                        AppStrings.date,
                        color: AppColors.black,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 5.h),
                      appTextField(
                        controller: taskController.dateController,
                        prefix: Icons.date_range,
                        hintText: AppStrings.enter_date,
                        readOnly: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return '';
                          }
                          return null;
                        },
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2101),
                          );
                          if (pickedDate != null) {
                            taskController.dateController.text =
                                DateFormat('dd/MM/yyyy').format(pickedDate);
                          }
                        },
                      ),
                      SizedBox(height: 30.h),
                      Center(
                        child: appButton(
                          onTap: () async {
                            if (taskController.validation(formKey)) {
                              widget.isEdit
                                  ? await taskController.editTask(widget.task!)
                                  : await taskController.addTask();
                            }
                          },
                          height: 35.h,
                          width: 150.w,
                          borderRadius: BorderRadius.circular(15.r),
                          buttonColor: AppColors.appBarColor.withOpacity(0.7),
                          buttonText: widget.isEdit
                              ? AppStrings.update
                              : AppStrings.add,
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  ),
                ),
              ),
              Visibility(
                visible: taskController.loading.value,
                child: appLoader(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
