
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../../../core/base_controllers/send_data_controller.dart';
import '../../../../../core/core_components/pop_up.dart';
import '../../../../doctors/presentation/screens/doctors_screen.dart';
import '../../../data/data_source/auth_data_source.dart';

class RegisterController extends SendDataController<void> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final firstNameController = TextEditingController();
  final middleNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  bool validate() {
    if (super.validate()) {
      return true;
    }
    if (confirmPasswordController.text != passwordController.text) {
      showSnackBar('confirm password does not match password!');
    }
    return false;
  }

  @override
  Future callApi() => AuthDataSource.register(
      email: emailController.text,
      password: passwordController.text,
      firstName: firstNameController.text,
      phone: phoneController.text,
      location: addressController.text,
      lastName: lastNameController.text,
      middleName: middleNameController.text,
  );

  @override
  void onSuccess(data) {
    super.onSuccess(data);
    Get.offAllNamed(DoctorsScreen.name);
  }
}
