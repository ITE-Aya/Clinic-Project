import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../controller/doctor_info/doctor_info_controller.dart';

class MakeRate extends GetView<DoctorInfoController> {
  const MakeRate._();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
              'Rate : ${controller.model.name}',
              style: TextStyle(
                color: context.theme.primaryColor,
                fontSize: 18.sp
              ),
          ),
          IconTheme(
            data: IconThemeData(
              color: context.theme.primaryColor
            ),
            child: RatingBar(
                ratingWidget: RatingWidget(
                  empty: Icon(Icons.star_border,),
                  full:Icon(Icons.star,),
                  half:Icon(Icons.star_half,)
                ),
                onRatingUpdate: (val){
                  controller.rate = val;
                },
                allowHalfRating: true,
            ),
          ),
          ElevatedButton(
              onPressed: (){
                controller.sendData();
                Get.back();
              },
              child: const Text('Submit')
          )
        ].map(
            (e) => Padding(
                padding: EdgeInsets.all(2.5.w),
                child: e,
            )
        ).toList(),
      ),
    );
  }
  static void show() => Get.dialog(const MakeRate._());
}
