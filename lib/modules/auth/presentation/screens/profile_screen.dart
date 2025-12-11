
import 'package:clinic_user_final/core/consts/color_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import '../../../../core/core_components/state_component.dart';
import '../../../doctors/presentation/screens/appointments_screen.dart';
import '../../../doctors/presentation/screens/reports_screen.dart';
import '../controller/profile/profile_controller.dart';
import '../controller/profile/profile_binding.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  static const name = '/profile';
  static final page = GetPage(
      name: name,
      page: () => const ProfileScreen(),
      binding: ProfileBinding()
  );

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: GetBuilder<ProfileController>(
        builder: (_)=>StatusComponent(
            state: controller.state,
            onSuccess: (_,data) =>SingleChildScrollView(
                child: SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      ListTile(
                        title: Text(data.firstName+" "+data.middleName+" "+data.lastName),
                        subtitle: const Text("name"),
                        leading: Icon(Icons.people,color:AppColors.darkBlue),
                      ),
                      Divider(thickness: 0.2,),
                      ListTile(
                        title: Text(data.phone),
                        subtitle: const Text("phone"),
                        leading: Icon(Icons.phone,color:AppColors.darkBlue),

                      ),
                      Divider(thickness: 0.2,),

                      ListTile(
                        title: Text(data.location),
                        subtitle: const Text("location"),
                        leading: Icon(Icons.location_on_outlined,color:AppColors.darkBlue),

                      ),
                      Divider(thickness: 0.2,),

                      ListTile(
                        title: Text('my appointments : ${data.appointments.length}'),
                        subtitle: const Text("view all"),
                        leading: Icon(Icons.list_alt,color:AppColors.darkBlue),
                        trailing: const Icon(Icons.arrow_forward_ios),

                        onTap: ()=> AppointmentsScreen.navigate(data.appointments),
                      ),
                      Divider(thickness: 0.2,),

                      ListTile(
                        title: Text('my medical reports : ${data.reports.length}'),
                        subtitle: const Text("view all"),
                        trailing: const Icon(Icons.arrow_forward_ios),

                        leading: Icon(Icons.medical_information,color:AppColors.darkBlue),
                        onTap: ()=> ReportsScreen.navigate(data.reports),
                      ),

                    ],
                  ),
                )
            ),
            retry: controller.loadData,
        ),
      ),
    );
  }
}
