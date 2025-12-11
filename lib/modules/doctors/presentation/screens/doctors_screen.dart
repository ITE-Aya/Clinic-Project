import 'package:clinic_user_final/core/consts/color_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/core_components/state_component.dart';
import '../../../../core/storage/storage_handler.dart';
import '../../../auth/presentation/controller/profile/profile_controller.dart';
import '../../../auth/presentation/screens/profile_screen.dart';
import '../components/doctor_view.dart';
import '../controller/doctors/doctors_controller.dart';
import '../controller/doctors/doctors_binding.dart';
import 'doctor_search_delegate.dart';

class DoctorsScreen extends GetView<DoctorsController> {
  const DoctorsScreen({super.key});

  static const name = '/doctors';
  static final page = GetPage(
      name: name, page: () => const DoctorsScreen(), binding: DoctorsBinding());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("All Doctors"),
        actions: [
          IconButton(
              onPressed: () => DoctorSearchDelegate.showNameSearch(context),
              icon: const Icon(Icons.search))
        ],
      ),
      body: GetBuilder<DoctorsController>(
        builder: (_) => StatusComponent(
          state: controller.state,
          onSuccess: (_, data) => ListView.builder(
            itemCount: data.length,
            itemBuilder: (_, i) => DoctorView(data[i]),
          ),
          retry: controller.loadData,
        ),
      ),
      drawer: GetBuilder<ProfileController>(
          builder: (_) => StatusComponent(
              state: _.state,
              onSuccess: (_, d) => Drawer(
                    child: MediaQuery(
                      data: const MediaQueryData(viewInsets: EdgeInsets.zero),
                      child: ListView(
                        children: [
                          DrawerHeader(
                            padding: EdgeInsets.zero,
                            child: Container(
                              color: context.theme.primaryColor,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ListTile(
                                    title: Text(
                                      d.firstName + " " + d.lastName,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    subtitle: Text(
                                      d.email,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                    leading: Icon(Icons.email,color: AppColors.darkGrey),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          ListTile(
                            leading: const Icon(Icons.person,color: AppColors.darkGrey,),
                            title:  Text('My Profile',style:TextStyle(color: AppColors.darkGrey)),
                            onTap: () => Get.toNamed(ProfileScreen.name),
                            trailing: const Icon(Icons.arrow_forward_ios),

                          ),

                          Divider(thickness: 0.2,),
                          ListTile(
                            leading: const Icon(Icons.medical_information,color:AppColors.darkGrey),
                            title: const Text('Search by specialization',style:TextStyle(color: AppColors.darkGrey)),
                            onTap: () =>
                                DoctorSearchDelegate.showSpecializationSearch(
                                    context),
                            trailing: const Icon(Icons.arrow_forward_ios),

                          ),
                          Divider(thickness: 0.2,),

                          ListTile(
                            leading: const Icon(Icons.location_on,color: AppColors.darkGrey),
                            title: const Text('Search by location',style:TextStyle(color: AppColors.darkGrey)),
                            onTap: () =>
                                DoctorSearchDelegate.showLocationSearch(
                                    context),
                          ),
                          Divider(thickness: 0.2,),

                          ListTile(
                            leading: const Icon(Icons.logout,color: AppColors.darkGrey),
                            title: const Text('Logout',style:TextStyle(color: AppColors.darkGrey)),
                            onTap: () async {
                              await StorageHandler().removeToken();
                              Get.offAllNamed('/');
                            },
                            trailing: const Icon(Icons.arrow_forward_ios),

                          ),
                        ],
                      ),
                    ),
                  ))),
    );
  }
}
