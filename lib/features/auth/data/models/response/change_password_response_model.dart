import 'dart:convert';

class ChangePasswordResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final dynamic data;

  ChangePasswordResponseModel({
    this.success,
    this.code,
    this.message,
    this.data,
  });

  factory ChangePasswordResponseModel.fromJson(String str) =>
      ChangePasswordResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ChangePasswordResponseModel.fromMap(Map<String, dynamic> json) =>
      ChangePasswordResponseModel(
        success: json["success"],
        code: json["code"],
        message: json["message"],
        data: json["data"],
      );

  Map<String, dynamic> toMap() => {
    "success": success,
    "code": code,
    "message": message,
    "data": data,
  };
}
