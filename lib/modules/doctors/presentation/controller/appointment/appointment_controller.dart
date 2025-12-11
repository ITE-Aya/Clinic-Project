
import 'package:clinic_user_final/modules/auth/presentation/controller/profile/profile_controller.dart';
import 'package:get/get.dart';

import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../../../core/core_components/pop_up.dart';
import '../../../../../core/handler/handler.dart';
import '../../../data/data_source/doctor_data_source.dart';
import '../../../data/model/doctor_model.dart';

class AppointmentController extends LoadDataController<List<String>> {
  final DoctorModel model;
  final DateTime date;

  AppointmentController(this.model, this.date);

  @override
  Future<List<String>> callApi() => DoctorDataSource.getAvailableTimes(
      id: model.id, day: _getDayName(date), date: date);

  String _getDayName(DateTime date) {
    final weekdays = [
      'sunday',
      'monday',
      'tuesday',
      'wednesday',
      'thursday',
      'friday',
      'saturday'
    ];
    return weekdays[date.weekday - 1];
  }

  void bookAppointment(String time) async {
    showLoader();
    var result = await handle(() =>
        DoctorDataSource.bookAppointment(id: model.id, time: time, date: date));
    Get.back();
    result.fold(
            (message) => showSnackBar(message),
            (data) {
              showSnackBar('appointment created successfully!!');
              Get.back();
              Get.find<ProfileController>().loadData();
            }
    );
  }

}
