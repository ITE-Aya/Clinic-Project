import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../consts/app_assets.dart';


class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.message, this.retry});
  final String message;
  final VoidCallback? retry;


  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context);
    return Column(
      children: [
        Lottie.asset(
            LottieConst.error,
            width: 50.vmin
        ),
        Text(message),
        Visibility(
          visible: retry != null,
          child: ElevatedButton(
            onPressed: () => retry?.call(),
            child: Text('Try Again'.tr),
          ),
        )
      ],
    );
  }
}
