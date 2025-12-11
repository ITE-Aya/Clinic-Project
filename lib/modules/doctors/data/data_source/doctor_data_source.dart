import '../../../../core/consts/api_const.dart';
import '../../../../core/network/network_helper.dart';
import '../model/doctor_model.dart';
import 'package:intl/intl.dart';

class DoctorDataSource {


  static Future<List<DoctorModel>> getDoctors()async{
    var result = await NetworkHelper().get(ApiConst.doctors);
    return (result.data['data'] as List).map(
            (e) => DoctorModel.fromJson(e))
        .toList();
  }

  static Future<List<DoctorModel>> searchName(String name)async{
    if(name.isEmpty) return [];
    var result = await NetworkHelper().get(ApiConst.searchName(name));
    return (result.data['data'] as List).map(
            (e) => DoctorModel.fromJson(e))
        .toList();
  }

  static Future<List<DoctorModel>> searchSpecialization(String s)async{
    if(s.isEmpty) return [];
    var result = await NetworkHelper().get(ApiConst.searchSpecialization(s));
    return (result.data['data'] as List).map(
            (e) => DoctorModel.fromJson(e))
        .toList();
  }

  static Future<List<DoctorModel>> searchLocation(String location)async{
    if(location.isEmpty) return [];
    var result = await NetworkHelper().get(ApiConst.searchLocation(location));
    return (result.data['data'] as List).map(
            (e) => DoctorModel.fromJson(e))
        .toList();
  }

  static Future<List<String>> getAvailableTimes({
    required int id,
    required String day,
    required DateTime date
  })async{
    var response = await NetworkHelper().get(
        ApiConst.availableTimes(id: id, day: day, date: DateFormat('yyyy-MM-dd').format(date))
    );
    print(response.data);
    return (response.data as List).map((e) => e.toString()).toList();
  }


  static Future<void> bookAppointment({
    required int id,
    required String time,
    required DateTime date
  })async{
    await NetworkHelper().post(
        ApiConst.addAppointment,
        body: {
          'doctor_id':id,
          'date':DateFormat('yyyy-MM-dd').format(date),
          'time':time,
        }
    );
  }

  static Future<void> rate(int id,num rate)async{
    await NetworkHelper().post(ApiConst.rate(id, rate),);
  }

  static Future<void> deleteAppointment(int id)async{
    await NetworkHelper().delete(ApiConst.deleteAppointment(id),);
  }

}