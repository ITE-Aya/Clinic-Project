
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/consts/color_const.dart';
import '../../../../core/core_components/app_network_image.dart';
import '../../../../core/core_components/state_component.dart';
import '../../data/model/doctor_model.dart';
import '../controller/appointment/appointment_controller.dart';
import '../controller/appointment/appointment_binding.dart';


class AppointmentScreen extends GetView<AppointmentController> {
  const AppointmentScreen({super.key});

  static const _name = '/appointment';
  static final page = GetPage(
      name: _name,
      page: () => const AppointmentScreen(),
      binding: AppointmentBinding()
  );

  static void navigate(DoctorModel model,DateTime date) =>
      Get.toNamed(_name,arguments: {
        'date':date,
        'model':model
      });

  @override
  Widget build(BuildContext context) {
    var model = controller.model;
    var borderRadius = BorderRadius.circular(2.5.vmin);
    return Scaffold(
      appBar: AppBar(
        title: Text(model.name),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 45.vmin,
            margin: EdgeInsets.all(2.5.vmin),
            decoration: BoxDecoration(
                color: AppColors.lightGrey,
                borderRadius: borderRadius
            ),
            child: ClipRRect(
              borderRadius: borderRadius,
              child: Image.asset("assets/jpg/picture2.jpg",fit: BoxFit.cover,),
              // child: AppNetworkImage(
              //   model.photo,
              //   fit: BoxFit.cover,
              // ),
            ),
          ),
          Expanded(
              child: GetBuilder<AppointmentController>(
                builder: (_) => StatusComponent(
                    state: controller.state,
                    onSuccess: (_,data) => ListView.separated(
                      itemCount: data.length,
                      itemBuilder: (_,i) =>
                        ListTile(
                          leading: const Icon(Icons.date_range),
                          title: Text(data[i]),
                          subtitle: Text(DateFormat('yyyy-MM-dd').format(controller.date)),
                          onTap: () => controller.bookAppointment(data[i]),
                        ),
                      separatorBuilder: (_,__) => const Divider(color: AppColors.grey,),
                    ),

                )
              )
          )
        ],
      ),
    );
  }
}
