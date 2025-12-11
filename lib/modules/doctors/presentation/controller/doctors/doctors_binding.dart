import 'package:get/get.dart';
import '../../../../auth/presentation/controller/profile/profile_controller.dart';
import 'doctors_controller.dart';


class DoctorsBinding extends Bindings {

    @override
    void dependencies(){
        Get.put(DoctorsController());
        Get.put(ProfileController());
    }

}