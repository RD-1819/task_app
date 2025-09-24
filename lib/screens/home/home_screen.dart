import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../widgets/app_dialog_box.dart';
import '../../widgets/app_loader.dart';
import '../../widgets/app_text.dart';
import '../task/task_screen.dart';
import 'home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  HomeController homeController = Get.put(HomeController());

  @override
  void initState() {
    homeController.getAllTasks();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        centerTitle: true,
        title: appText(
          AppStrings.app_name,
          fontSize: 20.sp,
          fontWeight: FontWeight.bold,
        ),
      ),
      body: Obx(
        () => Stack(
          children: [
            homeController.tasks.isNotEmpty
                ? Column(
                    children: [
                      SizedBox(height: 10.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: Row(
                          children: [
                            DropdownButtonHideUnderline(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 10.w, vertical: 5.h),
                                decoration: BoxDecoration(
                                  color: AppColors.appBarColor.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10.r),
                                ),
                                child: DropdownButton(
                                  value: homeController.filterValue.value,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  icon: Icon(
                                    Icons.keyboard_arrow_down,
                                    color: AppColors.black.withOpacity(0.7),
                                    size: 25.sp,
                                  ),
                                  items: homeController.filterList.map((value) {
                                    return DropdownMenuItem(
                                      value: value,
                                      child: appText(
                                        value,
                                        color: AppColors.black,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (newValue) {
                                    homeController.filterValue.value =
                                        newValue.toString();
                                    homeController.getAllTasks();
                                  },
                                ),
                              ),
                            ),
                            SizedBox(width: 10.w),
                            Expanded(
                              child: DropdownButtonHideUnderline(
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 10.w, vertical: 5.h),
                                  decoration: BoxDecoration(
                                    color:
                                        AppColors.appBarColor.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10.r),
                                  ),
                                  child: DropdownButton(
                                    value: homeController.sortValue.value,
                                    padding: EdgeInsets.zero,
                                    style: TextStyle(
                                      color: AppColors.black,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    icon: Icon(
                                      Icons.keyboard_arrow_down,
                                      color: AppColors.black.withOpacity(0.7),
                                      size: 25.sp,
                                    ),
                                    selectedItemBuilder: (context) =>
                                        homeController.sortList
                                            .map(
                                              (value) => Container(
                                                width: 100.w,
                                                alignment: Alignment.centerLeft,
                                                child: appText(
                                                  value,
                                                  color: AppColors.black,
                                                  textAlign: TextAlign.left,
                                                  fontSize: 14.sp,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            )
                                            .toList(),
                                    items: homeController.sortList.map((value) {
                                      return DropdownMenuItem(
                                        value: value,
                                        child: appText(
                                          value,
                                          color: AppColors.black,
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (newValue) {
                                      homeController.sortValue.value =
                                          newValue.toString();
                                      homeController.getAllTasks();
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Expanded(
                        child: ListView.separated(
                          itemCount: homeController.tasks.length,
                          shrinkWrap: true,
                          padding: EdgeInsets.symmetric(
                              vertical: 10.h, horizontal: 16.w),
                          separatorBuilder: (context, index) =>
                              SizedBox(height: 15.h),
                          itemBuilder: (context, index) => Container(
                            padding: EdgeInsets.all(15.r),
                            decoration: BoxDecoration(
                              color: AppColors.appBarColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Checkbox(
                                  value:
                                      homeController.tasks[index].isCompleted,
                                  activeColor: AppColors.appBarColor,
                                  onChanged: (value) {
                                    if (value!) {
                                      homeController.updateStatus(
                                          homeController.tasks[index], value);
                                    }
                                  },
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      appText(
                                        homeController.tasks[index].title!,
                                        color: AppColors.black,
                                        textAlign: TextAlign.left,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.w800,
                                      ),
                                      SizedBox(height: 5.h),
                                      appText(
                                        homeController
                                            .tasks[index].description!,
                                        color: AppColors.black.withOpacity(0.8),
                                        textAlign: TextAlign.left,
                                        fontSize: 14.sp,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      SizedBox(height: 5.h),
                                      appText(
                                        homeController.tasks[index].date!,
                                        color: AppColors.black.withOpacity(0.7),
                                        textAlign: TextAlign.left,
                                        fontSize: 12.sp,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(width: 10.w),
                                Column(
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.to(
                                          () => TaskScreen(
                                            isEdit: true,
                                            task: homeController.tasks[index],
                                          ),
                                          duration: const Duration(
                                              seconds: 1, milliseconds: 400),
                                          transition: Transition.circularReveal,
                                        );
                                      },
                                      child: Icon(
                                        Icons.edit,
                                        color: AppColors.appBarColor
                                            .withOpacity(0.8),
                                        size: 25.sp,
                                      ),
                                    ),
                                    SizedBox(height: 10.h),
                                    InkWell(
                                      onTap: () {
                                        appDialogBox(
                                          title: AppStrings.delete_task,
                                          content: AppStrings.delete_task_msg,
                                          confirmText: AppStrings.delete,
                                          cancelText: AppStrings.cancel,
                                          confirmBtnColor: AppColors.red,
                                          confirm: () {
                                            homeController.deleteTask(
                                                homeController.tasks[index]);
                                          },
                                        );
                                      },
                                      child: Icon(
                                        Icons.delete,
                                        color: Colors.red.withOpacity(0.8),
                                        size: 25.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: appText(
                      AppStrings.no_tasks,
                      color: AppColors.black,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
            Visibility(
              visible: homeController.loading.value,
              child: appLoader(),
            ),
          ],
        ),
      ),
      floatingActionButton: InkWell(
        onTap: () {
          Get.to(
            () => TaskScreen(),
            duration: const Duration(seconds: 1, milliseconds: 400),
            transition: Transition.circularReveal,
          );
        },
        child: Container(
          height: 60.h,
          width: 60.w,
          decoration: BoxDecoration(
            color: AppColors.appBarColor.withOpacity(0.8),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.appBarColor.withOpacity(0.5),
                blurRadius: 10.r,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Icon(
            Icons.add,
            color: AppColors.white,
            size: 30.sp,
          ),
        ),
      ),
    );
  }
}
