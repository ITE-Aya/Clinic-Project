import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../data/model/appointment_model.dart';
import '../components/appointment_view.dart';
import '../controller/appointments/appointments_controller.dart';
import '../controller/appointments/appointments_binding.dart';

class AppointmentsScreen extends GetView<AppointmentsController> {
  const AppointmentsScreen({super.key});

  static const _name = '/appointments';
  static final page = GetPage(
      name: _name,
      page: () => const AppointmentsScreen(),
      binding: AppointmentsBinding());

  static void navigate(List<AppointmentModel> appointments) =>
      Get.toNamed(_name, arguments: appointments);

  @override
  Widget build(BuildContext context) {
    var appointments = controller.appointments;
    return Scaffold(
      appBar: AppBar(
        title: Text('My Appointments'),
      ),
      body: ListView.separated(
          itemBuilder: (_,i) => AppointmentView(appointments[i]),
          separatorBuilder: (_,__)=> const Divider(),
          itemCount: appointments.length
      ),
    );
  }
}
