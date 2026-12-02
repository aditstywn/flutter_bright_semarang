import 'dart:convert';

class ChangePasswordRequestModel {
  final String? passwordOld;
  final String? password;
  final String? passwordConfirmation;

  ChangePasswordRequestModel({
    this.passwordOld,
    this.password,
    this.passwordConfirmation,
  });

  factory ChangePasswordRequestModel.fromJson(String str) =>
      ChangePasswordRequestModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ChangePasswordRequestModel.fromMap(Map<String, dynamic> json) =>
      ChangePasswordRequestModel(
        passwordOld: json["password_old"],
        password: json["password"],
        passwordConfirmation: json["password_confirmation"],
      );

  Map<String, dynamic> toMap() => {
    "password_old": passwordOld,
    "password": password,
    "password_confirmation": passwordConfirmation,
  };
}
