import 'doctor_info_controller.dart';
import 'package:get/get.dart';

class DoctorInfoBinding extends Bindings {

  @override
  void dependencies() {
    Get.put(DoctorInfoController(Get.arguments));
  }
}