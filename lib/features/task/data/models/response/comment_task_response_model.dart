import 'dart:convert';

class CommentTaskResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final Data? data;

  CommentTaskResponseModel({this.success, this.code, this.message, this.data});

  factory CommentTaskResponseModel.fromJson(String str) =>
      CommentTaskResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory CommentTaskResponseModel.fromMap(Map<String, dynamic> json) =>
      CommentTaskResponseModel(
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
  final int? commentId;
  final String? createdAt;

  Data({this.commentId, this.createdAt});

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) =>
      Data(commentId: json["comment_id"], createdAt: json["created_at"]);

  Map<String, dynamic> toMap() => {
    "comment_id": commentId,
    "created_at": createdAt,
  };
}
