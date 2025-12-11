import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../consts/app_assets.dart';
import '../consts/color_const.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.width});
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'logo',
      child: SvgPicture.asset(
        SvgConst.logo,
        colorFilter: const ColorFilter.mode(AppColors.white, BlendMode.srcIn),
        width: width ?? 50.vmin,
      ),
    );
  }
}
