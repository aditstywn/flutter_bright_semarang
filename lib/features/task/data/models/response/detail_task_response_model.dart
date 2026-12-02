import 'dart:convert';

class DetailTaskResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final Data? data;

  DetailTaskResponseModel({this.success, this.code, this.message, this.data});

  factory DetailTaskResponseModel.fromJson(String str) =>
      DetailTaskResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory DetailTaskResponseModel.fromMap(Map<String, dynamic> json) =>
      DetailTaskResponseModel(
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
  final int? id;
  final String? namaTask;
  final String? linkTask;
  final String? fileTaskUrl;
  final String? deskripsi;
  final DateTime? deadlineDate;
  final String? status;
  final Author? author;
  final List<Comment>? comments;

  Data({
    this.id,
    this.namaTask,
    this.linkTask,
    this.fileTaskUrl,
    this.deskripsi,
    this.deadlineDate,
    this.status,
    this.author,
    this.comments,
  });

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    id: json["id"],
    namaTask: json["nama_task"],
    linkTask: json["link_task"],
    fileTaskUrl: json["file_task_url"],
    deskripsi: json["deskripsi"],
    deadlineDate: json["deadline_date"] == null
        ? null
        : DateTime.parse(json["deadline_date"]),
    status: json["status"],
    author: json["author"] == null ? null : Author.fromMap(json["author"]),
    comments: json["comments"] == null
        ? []
        : List<Comment>.from(json["comments"]!.map((x) => Comment.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "nama_task": namaTask,
    "link_task": linkTask,
    "file_task_url": fileTaskUrl,
    "deskripsi": deskripsi,
    "deadline_date": deadlineDate == null
        ? null
        : "${deadlineDate!.year.toString().padLeft(4, '0')}-${deadlineDate!.month.toString().padLeft(2, '0')}-${deadlineDate!.day.toString().padLeft(2, '0')}",
    "status": status,
    "author": author?.toMap(),
    "comments": comments == null
        ? []
        : List<dynamic>.from(comments!.map((x) => x.toMap())),
  };
}

class Author {
  final int? id;
  final String? nama;

  Author({this.id, this.nama});

  factory Author.fromJson(String str) => Author.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Author.fromMap(Map<String, dynamic> json) =>
      Author(id: json["id"], nama: json["nama"]);

  Map<String, dynamic> toMap() => {"id": id, "nama": nama};
}

class Comment {
  final int? id;
  final int? userId;
  final String? userName;
  final String? role;
  final String? comment;
  final String? createdAt;

  Comment({
    this.id,
    this.userId,
    this.userName,
    this.role,
    this.comment,
    this.createdAt,
  });

  factory Comment.fromJson(String str) => Comment.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Comment.fromMap(Map<String, dynamic> json) => Comment(
    id: json["id"],
    userId: json["user_id"],
    userName: json["user_name"],
    role: json["role"],
    comment: json["comment"],
    createdAt: json["created_at"],
  );

  Map<String, dynamic> toMap() => {
    "id": id,
    "user_id": userId,
    "user_name": userName,
    "role": role,
    "comment": comment,
    "created_at": createdAt,
  };
}
