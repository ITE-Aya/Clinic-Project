
import 'package:get/get.dart';
import '../../../../../core/base_controllers/send_data_controller.dart';
import '../../../../../core/core_components/pop_up.dart';
import '../../../data/data_source/doctor_data_source.dart';
import '../../../data/model/doctor_model.dart';
import '../../screens/doctors_screen.dart';

class DoctorInfoController extends SendDataController {

  final DoctorModel model;
  DoctorInfoController(this.model);

  num? rate = null;
  // rate
  @override
  Future callApi() =>DoctorDataSource.rate(model.id,rate!);

  @override
  bool validate() {
    if(rate == null){
      showSnackBar('Enter rate first!!');
    }
    return rate != null;
  }

  @override
  void onSuccess(data) {
    super.onSuccess(data);
    Get.offAllNamed(DoctorsScreen.name);
  }
}