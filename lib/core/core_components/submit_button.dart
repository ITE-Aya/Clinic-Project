


import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../consts/color_const.dart';

class SubmitButton extends StatelessWidget {
  final Color? color;
  final Color? fontColor;
  final double? fontSize;
  final String? label;
  final VoidCallback? onTap;
  final double? width;
  final Widget? icon;

  const SubmitButton({
    super.key,
    this.color,
    this.fontColor,
    this.fontSize,
    this.label,
    this.onTap,
    this.width,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: AppColors.blue.withOpacity(0.5),
      borderRadius: BorderRadius.circular(2.5.vmin),
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(2.5.vmin),
        width: width ?? 50.vmin,
        height: (width ?? 50.vmin)*.225,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: (color ?? AppColors.blue).withOpacity(.9),
          borderRadius: BorderRadius.circular(2.5.vmin),
        ),
        child: Text(
          label ?? "Submit".tr,
          style: TextStyle(
              fontSize: 14.spa,
              fontWeight: FontWeight.w500,
              color:fontColor ?? AppColors.white
          ),
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
