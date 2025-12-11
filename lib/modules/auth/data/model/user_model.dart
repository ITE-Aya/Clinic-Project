
import '../../../doctors/data/model/appointment_model.dart';
import '../../../doctors/data/model/report_model.dart';

class UserModel {
  final int id;
  final String firstName;
  final String middleName;
  final String lastName;
  final String phone;
  final String email;
  final String location;
  final List<AppointmentModel> appointments;
  final List<ReportModel> reports;

  UserModel({
    required this.id,
    required this.firstName,
    required this.middleName,
    required this.lastName,
    required this.phone,
    required this.email,
    required this.location,
    required this.appointments,
    required this.reports,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json["id"],
    firstName: json["frist_name"],
    middleName: json["middle_name"],
    lastName: json["last_name"],
    phone: json["phone"],
    email: json["email"],
    location: json["location"],
    appointments: (json['appointments'] as List).map(
            (e) => AppointmentModel.fromJson(e)
    ).toList(),
      reports: (json['reports'] as List).map(
            (e) => ReportModel.fromJson(e)
    ).toList()
  );

}