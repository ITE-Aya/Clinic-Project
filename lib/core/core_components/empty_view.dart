import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../consts/app_assets.dart';

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context);
    return Column(
      children: [
        Lottie.asset(
            LottieConst.empty,
            width: 70.vmin
        ),
        SizedBox(
          height: 5.vmin,
        ),
        Text(
          'This page is empty'.tr,
          style: TextStyle(
              fontSize: 14.spa
          ),
        )
      ],
    );
  }
}
