import 'dart:convert';

class CreateReminderResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final Data? data;

  CreateReminderResponseModel({
    this.success,
    this.code,
    this.message,
    this.data,
  });

  factory CreateReminderResponseModel.fromJson(String str) =>
      CreateReminderResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory CreateReminderResponseModel.fromMap(Map<String, dynamic> json) =>
      CreateReminderResponseModel(
        success: json["success"],
        code: json["code"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromMap(json["data"]),
      );

  Map<String, dynamic> toMap() => {
    "success": success,
    "code": code,
    "message": message,
    "data": data?.toMap(),
  };
}

class Data {
  final int? reminderId;
  final String? nama;
  final DateTime? deadline;
  final String? keterangan;
  final String? createdAt;

  Data({
    this.reminderId,
    this.nama,
    this.deadline,
    this.keterangan,
    this.createdAt,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    reminderId: json["reminder_id"],
    nama: json["nama"],
    deadline: json["deadline"] == null
        ? null
        : DateTime.parse(json["deadline"]),
    keterangan: json["keterangan"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toMap() => {
    "reminder_id": reminderId,
    "nama": nama,
    "deadline": deadline == null
        ? null
        : "${deadline!.year.toString().padLeft(4, '0')}-${deadline!.month.toString().padLeft(2, '0')}-${deadline!.day.toString().padLeft(2, '0')}",
    "keterangan": keterangan,
    "created_at": createdAt,
  };
}
