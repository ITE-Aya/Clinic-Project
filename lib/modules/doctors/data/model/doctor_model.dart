
import '../../../../core/consts/api_const.dart';

class DoctorModel {

    final int id;
    final String firstName;
    final String middleName;
    final String lastName;
    final String specialty;
    final String location;
    final String holiday;
    final String firstAppointment;
    final String lastAppointment;
    final String phone;
    final String email;
    final String priceOfOneAppointment;
    final String rate;
    final String patientNum;
    final String description;
    final String photo;

    String get name => '$firstName $middleName $lastName';

    DoctorModel({
        required this.id,
        required this.firstName,
        required this.middleName,
        required this.lastName,
        required this.specialty,
        required this.location,
        required this.holiday,
        required this.firstAppointment,
        required this.lastAppointment,
        required this.phone,
        required this.email,
        required this.priceOfOneAppointment,
        required this.rate,
        required this.patientNum,
        required this.description,
        required this.photo,
    });

    factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
        id: json["id"],
        firstName: json["frist_name"],
        middleName: json["middle_name"],
        lastName: json["last_name"],
        specialty: json["specialty"],
        location: json["location"],
        holiday: json["holiday"],
        firstAppointment: json["first_apoiment"],
        lastAppointment: json["last_apoiment"],
        phone: json["phone"],
        email: json["email"],
        priceOfOneAppointment: json["price_of_one_apoiment"],
        rate: json["rate"],
        patientNum: json["patient_num"],
        description: json["description"],
        photo: ApiConst.image(json["photo"]),
    );

}
