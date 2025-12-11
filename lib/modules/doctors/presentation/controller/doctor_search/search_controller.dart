
import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../data/data_source/doctor_data_source.dart';
import '../../../data/model/doctor_model.dart';

abstract class DoctorSearchController extends LoadDataController<List<DoctorModel>> {

  String _value = '';

  set value(String value){
    _value = value;
    if(_value.isNotEmpty) {
      loadData();
    }
  }

  DoctorSearchController();

  factory DoctorSearchController.name() => _SearchNameController();
  factory DoctorSearchController.specialization() => _SearchSpecializationController();
  factory DoctorSearchController.location() => _SearchLocationController();


}

class _SearchNameController extends DoctorSearchController {
  @override
  Future<List<DoctorModel>> callApi() => DoctorDataSource.searchName(_value);
}

class _SearchSpecializationController extends DoctorSearchController {
  @override
  Future<List<DoctorModel>> callApi() => DoctorDataSource.searchSpecialization(_value);
}
class _SearchLocationController extends DoctorSearchController {
  @override
  Future<List<DoctorModel>> callApi() => DoctorDataSource.searchLocation(_value);
}