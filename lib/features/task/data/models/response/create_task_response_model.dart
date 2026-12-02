import 'dart:convert';

class CreateTaskResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final Data? data;

  CreateTaskResponseModel({this.success, this.code, this.message, this.data});

  factory CreateTaskResponseModel.fromJson(String str) =>
      CreateTaskResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory CreateTaskResponseModel.fromMap(Map<String, dynamic> json) =>
      CreateTaskResponseModel(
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
  final int? taskId;
  final String? status;

  Data({this.taskId, this.status});

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) =>
      Data(taskId: json["task_id"], status: json["status"]);

  Map<String, dynamic> toMap() => {"task_id": taskId, "status": status};
}
