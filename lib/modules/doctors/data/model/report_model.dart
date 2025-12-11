import 'doctor_model.dart';

class ReportModel {
  final int id;
  final String report;
  final DoctorModel? doctor;

  ReportModel({
    required this.id,
    required this.report,
    required this.doctor,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) => ReportModel(
    id: json["id"],
    report: json["report"],
    doctor:json["doctor"] != null? DoctorModel.fromJson(json["doctor"]):null,
  );

}
