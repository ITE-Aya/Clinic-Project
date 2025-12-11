
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/consts/color_const.dart';
import '../../../../core/core_components/app_network_image.dart';
import '../../data/model/doctor_model.dart';
import '../screens/doctor_info_screen.dart';

class DoctorView extends StatelessWidget {
  const DoctorView(this.model,{super.key});
  final DoctorModel model;

  @override
  Widget build(BuildContext context) {
    var borderRadius = BorderRadius.circular(2.5.vmin);

    return GestureDetector(
      onTap: () => DoctorInfoScreen.navigate(model),
      child: Container(
        width: double.infinity,
        height: 45.vmin,
        margin: EdgeInsets.all(2.5.vmin),
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: borderRadius
        ),
        child: ClipRRect(
          borderRadius: borderRadius,
          child: Row(
            children: [
              // Expanded(
              //     flex: 2,
              //     child: SizedBox(
              //       width: double.infinity,
              //       height: double.infinity,
              //       child: Image.asset("assets/pictuer.jpg")
              //       // AppNetworkImage(
              //       //   model.photo,
              //       //   fit: BoxFit.cover,
              //       // ),
              //     )
              // ),
              Expanded(
                  flex: 3,
                  child: DefaultTextStyle(
                    style: TextStyle(
                      fontSize: 18.5.sp,
                      color: AppColors.black
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    child: Padding(
                      padding: EdgeInsets.all(2.5.vmin),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Dr."+model.name,
                              style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                fontSize: 19.sp
                              )
                          ),
                          const Spacer(
                            flex: 1,
                          ),
                          ...[
                            Text(model.specialty),
                            Text(model.location),
                            Text(model.phone),
                          ].map((e) => Padding(
                              padding: EdgeInsets.symmetric(vertical: 1.vmin),
                              child: e,
                          )),
                          const Spacer(),
                        ]
                      ),
                    ),
                  )
              ),
             Icon(Icons.arrow_forward_ios),
            SizedBox(width: 5.w,)],
          ),
        ),
      ),
    );
  }
}
