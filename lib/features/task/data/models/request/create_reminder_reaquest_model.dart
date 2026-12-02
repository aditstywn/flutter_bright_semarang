import 'dart:convert';

class CreateReminderRequestModel {
  final String? nama;
  final DateTime? deadline;
  final String? keterangan;

  CreateReminderRequestModel({this.nama, this.deadline, this.keterangan});

  factory CreateReminderRequestModel.fromJson(String str) =>
      CreateReminderRequestModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory CreateReminderRequestModel.fromMap(Map<String, dynamic> json) =>
      CreateReminderRequestModel(
        nama: json["nama"],
        deadline: json["deadline"] == null
            ? null
            : DateTime.parse(json["deadline"]),
        keterangan: json["keterangan"],
      );

  Map<String, dynamic> toMap() => {
    "nama": nama,
    "deadline": deadline == null
        ? null
        : "${deadline!.year.toString().padLeft(4, '0')}-${deadline!.month.toString().padLeft(2, '0')}-${deadline!.day.toString().padLeft(2, '0')}",
    "keterangan": keterangan,
  };
}
