
import 'package:get/utils.dart';

class AppValidator {


  static String? validateEmail(String? email){
    if(email?.isEmpty ?? true){
      return 'email is required'.tr;
    }
    if(!email!.isEmail){
      return 'the text must be an email'.tr;
    }
    return null;
  }

  static String? validatePhoneNumber(String? phone){
    if(phone?.isEmpty ?? true){
      return 'phone is required'.tr;
    }
    if(!phone!.isPhoneNumber){
      return 'the input must be a valid phone number'.tr;
    }
    return null;
  }

  static String? Function(String?)? validateTextLength(String title,[int len = 8]){
    return (text){
      if(text == null || text.isEmpty) {
        return "$title ${"is required".tr}";
      }
      if(text.length < len) {
        return "$title ${"must be at least".tr} $len ${"character".tr}";
      }
    };
  }


}