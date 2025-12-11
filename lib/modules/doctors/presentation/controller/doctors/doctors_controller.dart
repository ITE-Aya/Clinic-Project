
import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../data/data_source/doctor_data_source.dart';
import '../../../data/model/doctor_model.dart';

class DoctorsController extends LoadDataController<List<DoctorModel>> {

    @override
    Future<List<DoctorModel>> callApi()
        => DoctorDataSource.getDoctors();

}