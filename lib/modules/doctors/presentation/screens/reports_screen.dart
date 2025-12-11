import 'package:clinic_user_final/core/consts/color_const.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../data/model/report_model.dart';



class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key, required this.reports});

  final List<ReportModel> reports;

  static const _name = '/reports';
  static final page = GetPage(
      name: _name,
      page: () => ReportsScreen(reports: Get.arguments,),
  );

  static void navigate(List<ReportModel> reports)=>
    Get.toNamed(_name,arguments: reports);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medical Reports'),
      ),
      body: ListView.separated(
          itemCount: reports.length,
          itemBuilder: (_,i) => Card(
            color: AppColors.lightGrey,
            child: ListTile(
              title: Text("Dr."+(reports[i].doctor?.name ?? '-')),
              subtitle: Text(reports[i].report),
            ),
          ),
          separatorBuilder: (_,__) => const SizedBox(height:5),
      ),
    );
  }
}
