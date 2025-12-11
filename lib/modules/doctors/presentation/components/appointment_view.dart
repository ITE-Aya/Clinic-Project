
import 'package:clinic_user_final/modules/doctors/data/data_source/doctor_data_source.dart';
import 'package:clinic_user_final/modules/doctors/presentation/controller/appointments/appointments_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/consts/color_const.dart';
import '../../data/model/appointment_model.dart';
import '../controller/appointment/appointment_controller.dart';

class AppointmentView extends GetView<AppointmentsController> {
  const AppointmentView(this.model, {super.key});
  final AppointmentModel model;

  @override
  Widget build(BuildContext context) {
    var borderRadius = BorderRadius.circular(2.5.vmin);

    return InkWell(
      onLongPress: ()=>controller.deleteAppointment(model.id),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.all(2.5.vmin),
        padding: EdgeInsets.all(2.5.vmin),
        decoration: BoxDecoration(
          color: AppColors.lightGrey,
          borderRadius: borderRadius,
        ),
        child: DefaultTextStyle(
          style: TextStyle(
            fontSize: 18.sp,
            color: AppColors.black
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                  'Appointment :',
                  style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.w500
                  ),
              ),
              Text('date : ${DateFormat("yyyy-MMM-dd").format(model.date)}'),
              Text('time : ${model.time}'),
              Text('duration : ${model.length} minute'),
              Text('price : ${model.price ?? 'unknown'}'),
              ListTile(
                title: Text(model.doctor.name),
                leading: CircleAvatar(
                  backgroundColor: AppColors.darkBlue
                  ,child:Text(model.doctor.firstName.characters.first),

                  // foregroundImage: NetworkImage(
                  //     model.doctor.photo
                  // ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
