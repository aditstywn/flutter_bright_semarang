import 'dart:convert';

class TaskResponseModel {
  final bool? success;
  final int? code;
  final String? message;
  final Data? data;

  TaskResponseModel({this.success, this.code, this.message, this.data});

  factory TaskResponseModel.fromJson(String str) =>
      TaskResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory TaskResponseModel.fromMap(Map<String, dynamic> json) =>
      TaskResponseModel(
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
  final Statistik? statistik;
  final List<Task>? tasks;

  Data({this.statistik, this.tasks});

  factory Data.fromJson(String str) => Data.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Data.fromMap(Map<String, dynamic> json) => Data(
    statistik: json["statistik"] == null
        ? null
        : Statistik.fromMap(json["statistik"]),
    tasks: json["tasks"] == null
        ? []
        : List<Task>.from(json["tasks"]!.map((x) => Task.fromMap(x))),
  );

  Map<String, dynamic> toMap() => {
    "statistik": statistik?.toMap(),
    "tasks": tasks == null
        ? []
        : List<dynamic>.from(tasks!.map((x) => x.toMap())),
  };
}

class Statistik {
  final int? totalTasks;
  final int? pending;
  final int? selesai;
  final int? terlambat;

  Statistik({this.totalTasks, this.pending, this.selesai, this.terlambat});

  factory Statistik.fromJson(String str) => Statistik.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Statistik.fromMap(Map<String, dynamic> json) => Statistik(
    totalTasks: json["total_tasks"],
    pending: json["pending"],
    selesai: json["selesai"],
    terlambat: json["terlambat"],
  );

  Map<String, dynamic> toMap() => {
    "total_tasks": totalTasks,
    "pending": pending,
    "selesai": selesai,
    "terlambat": terlambat,
  };
}

class Task {
  final int? id;
  final String? namaTask;
  final String? linkTask;
  final String? fileTaskUrl;
  final String? deskripsi;
  final DateTime? deadlineDate;
  final String? status;
  final String? createdAt;
  final String? updatedAt;
  final int? commentsCount;

  Task({
    this.id,
    this.namaTask,
    this.linkTask,
    this.fileTaskUrl,
    this.deskripsi,
    this.deadlineDate,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.commentsCount,
  });

  factory Task.fromJson(String str) => Task.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory Task.fromMap(Map<String, dynamic> json) => Task(
    id: json["id"],
    namaTask: json["nama_task"],
    linkTask: json["link_task"],
    fileTaskUrl: json["file_task_url"],
    deskripsi: json["deskripsi"],
    deadlineDate: json["deadline_date"] == null
        ? null
        : DateTime.parse(json["deadline_date"]),
    status: json["status"],
    createdAt: json["created_at"],
    updatedAt: json["updated_at"],
    commentsCount: json["comments_count"],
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
    "created_at": createdAt,
    "updated_at": updatedAt,
    "comments_count": commentsCount,
  };
}
