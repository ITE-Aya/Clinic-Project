import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/consts/app_assets.dart';
import '../../../../core/consts/color_const.dart';
import '../../../../core/core_components/app_logo.dart';
import '../controller/splash/splash_controller.dart';
import '../controller/splash/splash_binding.dart';

class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  static const name = '/';
  static final page = GetPage(
      name: name, page: () => const SplashScreen(), binding: SplashBinding());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        color: AppColors.blue,
        alignment: Alignment.center,
        child: const AppLogo(),
      ),
    );
  }
}
