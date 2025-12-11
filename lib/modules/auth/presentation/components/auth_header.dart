import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/core_components/app_logo.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: _HeaderClipper(),
      child: Container(
        alignment: Alignment.center,
        width: double.infinity,
        height: 75.vmin,
        color: context.theme.primaryColor,
        child: const AppLogo(),
      ),
    );
  }
}

class _HeaderClipper extends CustomClipper<Path>{
  @override
  Path getClip(Size size) {
    var x = size.width;
    var y = size.height;
    Path path = Path();
    // when ever you change the radius you need to calculate again using Pythagoras
    var waveH = x*(1-sqrt(15)/4);

    path..lineTo(0, y-waveH)
        ..arcToPoint(Offset(x/2, y-waveH),radius: Radius.circular(x))
        ..arcToPoint(Offset(x, y-waveH),radius: Radius.circular(x),clockwise: false)
        ..lineTo(x, y-waveH)
        ..lineTo(x, 0)
        ..close()
    ;
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => true;

}