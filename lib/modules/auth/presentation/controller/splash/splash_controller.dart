import 'package:get/get.dart';

import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../../doctors/presentation/screens/doctors_screen.dart';
import '../../screens/login_screen.dart';


class SplashController extends LoadDataController {

    @override
    Future callApi() => Future.delayed(const Duration(
        milliseconds: 2900
    ));

    @override
  void onSuccess(data) {
    Get.offAllNamed(DoctorsScreen.name);
  }
}