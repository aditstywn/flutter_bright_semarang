import 'package:image_picker/image_picker.dart';

class CreateTaskRequestModel {
  final String? namaTask;
  final String? linkTask;
  final String? deskripsi;
  final XFile? fileTask;
  final String? status;

  CreateTaskRequestModel({
    this.namaTask,
    this.linkTask,
    this.deskripsi,
    this.fileTask,
    this.status,
  });

  Map<String, String> toMap() => {
    "nama_task": namaTask ?? '',
    "link_task": linkTask ?? '',
    "deskripsi": deskripsi ?? '',
    "status": status ?? '',
  };
}
