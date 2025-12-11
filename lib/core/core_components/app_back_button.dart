import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    MediaQuery.of(context);
    return InkWell(
      onTap: Get.back,
      child: Container(
          width: 12.5.vmin,
          height: 12.5.vmin,
          padding: EdgeInsets.all(2.5.vmin),
          child: Icon(Icons.arrow_back)
      ),
    );
  }
}
