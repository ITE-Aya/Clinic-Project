
import '../../../../core/consts/api_const.dart';
import '../../../../core/network/network_helper.dart';
import '../../../../core/storage/storage_handler.dart';
import '../model/user_model.dart';


class AuthDataSource {

  static Future<void> register({
  required String email,
  required String password,
  required String firstName,
  required String middleName,
  required String lastName,
  required String phone,
  required String location,
})async{
    await NetworkHelper().post(
      ApiConst.register,
      body: {
        "email":email ,
        "password":password ,
        "first_name":firstName ,
        "middle_name":middleName ,
        "last_name":lastName ,
        "phone":phone ,
        "location":location ,
      }
    );
  }

  static Future<void> login({
  required String email,
  required String password,
})async{
    var response = await NetworkHelper().post(
      ApiConst.login,
      body: {
        "email":email ,
        "password":password ,
      }
    );
    var token = response.headers!['token']!;
    await StorageHandler().setToken(token);
  }


  static Future<UserModel> getProfile()async{
    var response = await NetworkHelper().get(ApiConst.profile);
    return UserModel.fromJson(response.data['data']);
  }

}