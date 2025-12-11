
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/consts/color_const.dart';
import '../../../../core/core_components/app_network_image.dart';
import '../../data/model/doctor_model.dart';
import '../components/make_rate_dialog.dart';
import '../controller/doctor_info/doctor_info_binding.dart';
import '../controller/doctor_info/doctor_info_controller.dart';
import 'appointment_screen.dart';

class DoctorInfoScreen extends GetView<DoctorInfoController> {
  const DoctorInfoScreen({super.key});

  static const _name = '/doctor_info';
  static final page = GetPage(
      name: _name,
      page: () => const DoctorInfoScreen(),
      binding: DoctorInfoBinding()
  );

  static void navigate(DoctorModel model) =>
      Get.toNamed(_name,arguments: model);

  @override
  Widget build(BuildContext context) {
    var model = controller.model;
    var borderRadius = BorderRadius.circular(2.5.vmin);
    return Scaffold(
      appBar: AppBar(
        title: Text("Dr."+model.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 2.h,),
            // Container(
            //   width: double.infinity,
            //   height: 45.vmin,
            //   margin: EdgeInsets.all(2.5.vmin),
            //   decoration: BoxDecoration(
            //       color: AppColors.lightGrey,
            //       borderRadius: borderRadius
            //   ),
            //   child: ClipRRect(
            //     borderRadius: borderRadius,
            //     child: AppNetworkImage(
            //       model.photo,
            //       fit: BoxFit.cover,
            //     ),
            //   ),
            // ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(2.5.vmin),
              decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: borderRadius
              ),
              child: ListTile(
                title: Text('Doctor rate : ${model.rate}'),
                leading: const Icon(Icons.star),
                iconColor: AppColors.darkBlue,
                textColor: AppColors.darkBlue,
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: MakeRate.show,
              ),
            ),
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(2.5.vmin),
              decoration: BoxDecoration(
                  color: AppColors.lightGrey,
                  borderRadius: borderRadius
              ),
              child: ListTile(
                title: Text('Specialty : ${model.specialty}'),
                leading: const Icon(Icons.medical_information),
                iconColor: AppColors.darkBlue,
                textColor: AppColors.darkBlue,
              ),
            ),
        
            const Divider(),
            ListTile(
              title: Text(model.phone),
              leading: const Icon(Icons.phone),
            ),
            ListTile(
              title: Text(model.email),
              leading: const Icon(Icons.email),
            ),
            ListTile(
              title: Text(model.location),
              leading: const Icon(Icons.location_on),
            ),
            ListTile(
              title:const Text('description'),
              subtitle: Text(model.description),
              leading: const Icon(Icons.description),
            ),
            ListTile(
              title: const Text('Start time for appointment'),
              subtitle: Text(model.firstAppointment),
              leading: const Icon(Icons.date_range),
            ),
            ListTile(
              title: const Text('End time for appointment'),
              subtitle: Text(model.lastAppointment),
              leading: const Icon(Icons.date_range),
            ),
            ElevatedButton(
                onPressed: ()=>_pickDate(context),
                child: const Text('Take Appointment')
            ),
            SizedBox(
              height: 5.vmin,
            ),
          ],
        ),
      ),
    );
  }

  void _pickDate(BuildContext context)async{
    var date = await showDatePicker(
        context: context,
        firstDate: DateTime.now().add(const Duration(hours: 1)),
        lastDate: DateTime.now().add(const Duration(days: 45)),
    );
    if(date != null){
      AppointmentScreen.navigate(controller.model,date);
    }
  }


}
