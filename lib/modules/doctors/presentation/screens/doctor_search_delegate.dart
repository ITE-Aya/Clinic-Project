
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/core_components/state_component.dart';
import '../components/doctor_view.dart';
import '../controller/doctor_search/search_controller.dart';

class DoctorSearchDelegate extends SearchDelegate{



  DoctorSearchDelegate._(String label):super(
      searchFieldLabel: label,
  );

  DoctorSearchController get controller => Get.find();

  static void showNameSearch(context)async{
    Get.put<DoctorSearchController>(DoctorSearchController.name());
    await showSearch(
        context: context,
        delegate: DoctorSearchDelegate._('search by name')
    );
    Get.delete<DoctorSearchController>();
  }

  static void showLocationSearch(context)async{
    Get.put<DoctorSearchController>(DoctorSearchController.location());
    await showSearch(
        context: context,
        delegate: DoctorSearchDelegate._('search by location')
    );
    Get.delete<DoctorSearchController>();
  }
  static void showSpecializationSearch(context)async{
    Get.put<DoctorSearchController>(DoctorSearchController.specialization());
    await showSearch(
        context: context,
        delegate: DoctorSearchDelegate._('search by specialization')
    );
    Get.delete<DoctorSearchController>();
  }

  @override
  List<Widget> buildActions(BuildContext context) {
    return [];
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
        onPressed: Get.back,
        icon: const Icon(Icons.arrow_back)
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    controller.value = query;
    return GetBuilder<DoctorSearchController>(
        builder: (_) => StatusComponent(
            state: controller.state,
            onSuccess: (_,data) => ListView.separated(
              itemCount: data.length,
              separatorBuilder: (_,__) => const Divider(),
              itemBuilder: (_,i) => ListTile(
                title: Text(data[i].name),
              ),
            )
        )
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    controller.value = query;
    return GetBuilder<DoctorSearchController>(
        builder: (_) => StatusComponent(
            state: controller.state,
            onSuccess: (_,data) => ListView.separated(
              itemCount: data.length,
              separatorBuilder: (_,__) => const Divider(),
              itemBuilder: (_,i) => DoctorView(data[i]),
            )
        )
    );
  }
}