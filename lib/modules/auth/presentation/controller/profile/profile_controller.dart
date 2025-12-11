
import '../../../../../core/base_controllers/load_data_controller.dart';
import '../../../data/data_source/auth_data_source.dart';
import '../../../data/model/user_model.dart';


class ProfileController extends LoadDataController<UserModel> {

    @override
    Future<UserModel> callApi() =>AuthDataSource.getProfile();

}