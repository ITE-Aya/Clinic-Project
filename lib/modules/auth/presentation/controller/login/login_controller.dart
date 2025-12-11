
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../../../core/base_controllers/send_data_controller.dart';
import '../../../../doctors/presentation/screens/doctors_screen.dart';
import '../../../data/data_source/auth_data_source.dart';


class LoginController extends SendDataController<void> {

    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    @override
    Future callApi() => AuthDataSource.login(
        email: emailController.text,
        password: passwordController.text
    );

    @override
  void onSuccess(_) {
    super.onSuccess(_);
    Get.offAllNamed(DoctorsScreen.name);
  }

}