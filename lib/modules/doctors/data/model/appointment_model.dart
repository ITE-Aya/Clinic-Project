import 'doctor_model.dart';

class AppointmentModel {
  final int id;
  final DateTime date;
  final String time;
  final num? price;
  final int length;
  final DoctorModel doctor;

  AppointmentModel({
    required this.id,
    required this.date,
    required this.time,
    required this.price,
    required this.length,
    required this.doctor,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) => AppointmentModel(
    id: json["id"],
    date: DateTime.parse(json["date"]),
    time: json["time"],
    price: json["price"],
    length: json["lenght"],
    doctor: DoctorModel.fromJson(json["doctor"]),
  );
}