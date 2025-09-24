// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_strings.dart';
import '../../widgets/app_text.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  //navigation
  _splashScreen() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
    animation = Tween<double>(begin: 0.0, end: 1.0).animate(controller);
    controller.forward();

    Future.delayed(const Duration(seconds: 3), () {
      Get.offAll(
        () => const HomeScreen(),
        duration: const Duration(seconds: 1, milliseconds: 400),
        transition: Transition.circularReveal,
      );
    });
  }

  @override
  void initState() {
    super.initState();

    _splashScreen();
  }

  @override
  void dispose() {
    controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: FadeTransition(
          opacity: animation,
          child: appText(
            AppStrings.app_name,
            color: AppColors.black,
            fontSize: 40.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
