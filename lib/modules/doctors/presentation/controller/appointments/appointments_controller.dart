
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../../../core/base_controllers/send_data_controller.dart';
import '../../../../../core/core_components/pop_up.dart';
import '../../../../../core/handler/handler.dart';
import '../../../data/data_source/doctor_data_source.dart';
import '../../../data/model/appointment_model.dart';


class AppointmentsController extends SendDataController<void> {

    final List<AppointmentModel> appointments;


    AppointmentsController(this.appointments);
    void deleteAppointment(int id)async{
      var result = await handle(() =>
          DoctorDataSource.deleteAppointment(id));
      Get.back();
      result.fold(
              (message) => showSnackBar(message),
              (data) {
            showSnackBar('appointment deleted successfully!!');
            Get.back();
          });
    }

  @override
    Future callApi() =>
         throw UnimplementedError();

}