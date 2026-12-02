import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/component/buttons.dart';
import '../../../../core/component/custom_textformfield.dart';
import '../../../../core/extensions/build_context_ext.dart';
import '../../../../core/style/color/colors_app.dart';
import '../../data/models/request/create_task_request_model.dart';
import '../../data/models/response/task_response_model.dart';
import '../bloc/submit_task/submit_task_bloc.dart';
import '../bloc/task/task_bloc.dart';

class CreateTaskPage extends StatefulWidget {
  final Task? task;
  const CreateTaskPage({super.key, this.task});

  @override
  State<CreateTaskPage> createState() => _CreateTaskPageState();
}

class _CreateTaskPageState extends State<CreateTaskPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaTaskController = TextEditingController();
  final TextEditingController _linkTaskController = TextEditingController();
  final TextEditingController _deskripsiController = TextEditingController();
  final TextEditingController _deadlineController = TextEditingController();

  // DateTime _deadlineDate = DateTime.now();
  PlatformFile? _pickedFile;
  int? _pickedFileSize;
  XFile? _fileTask;

  @override
  void initState() {
    if (widget.task != null) {
      _namaTaskController.text = widget.task!.namaTask ?? '';
      _deskripsiController.text = widget.task!.deskripsi ?? '';
    }
    super.initState();
  }

  Future<void> _pickFile() async {
    try {
      final file = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: [
          'pdf',
          'doc',
          'docx',
          'jpg',
          'jpeg',
          'png',
          'xls',
          'xlsx',
          'ppt',
          'pptx',
          'zip',
        ],
      );
      if (file == null || !mounted) return;

      final size = file.lengthSync() ?? await file.length();
      if (!mounted) return;

      setState(() {
        _pickedFile = file;
        _pickedFileSize = size;
        _fileTask = file.xFile;
      });
    } catch (_) {
      if (mounted) {
        context.showAlertError(message: 'Gagal memilih file tugas');
      }
    }
  }

  bool _isImageFile(String? extension) {
    final ext = (extension ?? '').toLowerCase();
    return ext == 'jpg' || ext == 'jpeg' || ext == 'png';
  }

  IconData _fileIcon(String? extension) {
    final ext = (extension ?? '').toLowerCase();
    if (ext == 'pdf') return Icons.picture_as_pdf_rounded;
    if (ext == 'doc' || ext == 'docx') return Icons.description_rounded;
    if (ext == 'xls' || ext == 'xlsx') return Icons.table_chart_rounded;
    if (ext == 'ppt' || ext == 'pptx') return Icons.slideshow_rounded;
    if (ext == 'zip') return Icons.folder_zip_rounded;
    return Icons.insert_drive_file_rounded;
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    final kb = bytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(2)} MB';
  }

  @override
  void dispose() {
    _namaTaskController.dispose();
    _linkTaskController.dispose();
    _deskripsiController.dispose();
    _deadlineController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        title: Text(
          '${widget.task?.namaTask != null ? 'Update' : 'Buat'} Tugas',
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: ColorsApp.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: ColorsApp.gray200),
            ),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.task_alt_rounded,
                        size: 20,
                        color: ColorsApp.primary,
                      ),
                      SizedBox(width: 8),
                      Text(
                        'Form Laporan Tugas',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: ColorsApp.gray900,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Lengkapi detail tugas dan lampiran file pendukung di bawah ini.',
                    style: TextStyle(fontSize: 12, color: ColorsApp.gray500),
                  ),
                  const SizedBox(height: 18),

                  CustomTextFormField(
                    controller: _namaTaskController,
                    label: 'Nama Tugas',
                    isRequired: true,
                    hintText: 'Contoh: Laporan Harian UI Dashboard',
                    prefixIcon: const Icon(
                      Icons.assignment_outlined,
                      size: 19,
                      color: ColorsApp.gray400,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama tugas tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),

                  CustomTextFormField(
                    controller: _linkTaskController,
                    label: 'Link Tugas',
                    isRequired: true,
                    hintText: 'https://drive.google.com/...',
                    keyboardType: TextInputType.url,
                    prefixIcon: const Icon(
                      Icons.link_rounded,
                      size: 19,
                      color: ColorsApp.gray400,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Link tugas tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),

                  CustomTextFormField(
                    controller: _deskripsiController,
                    label: 'Deskripsi Tugas',
                    isRequired: true,
                    hintText: 'Jelaskan detail pekerjaan yang dikerjakan...',
                    maxLines: 4,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Deskripsi tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),

                  const Text(
                    'Lampiran File (Opsional)',
                    style: TextStyle(
                      color: ColorsApp.gray700,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  if (_pickedFile == null)
                    Material(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      child: InkWell(
                        onTap: _pickFile,
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 20,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: ColorsApp.gray300),
                          ),
                          child: Column(
                            children: [
                              const Icon(
                                Icons.upload_file_outlined,
                                size: 30,
                                color: ColorsApp.gray400,
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFEF2F2),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'Pilih File',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                    color: ColorsApp.primary,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'PDF, DOC, DOCX, JPG, PNG, XLS, PPT, ZIP',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  color: ColorsApp.gray500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: ColorsApp.gray200),
                      ),
                      child: Column(
                        children: [
                          if (_isImageFile(_pickedFile!.extension) &&
                              _pickedFile!.path != null) ...[
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                File(_pickedFile!.path!),
                                width: double.infinity,
                                height: 170,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 10),
                          ],
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFEF2F2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  _fileIcon(_pickedFile!.extension),
                                  color: ColorsApp.primary,
                                  size: 20,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _pickedFile!.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: ColorsApp.gray900,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      _pickedFileSize != null
                                          ? '${(_pickedFile!.extension ?? 'FILE').toUpperCase()} • ${_formatFileSize(_pickedFileSize!)}'
                                          : (_pickedFile!.extension ?? 'FILE')
                                                .toUpperCase(),
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: ColorsApp.gray500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Expanded(
                                child: Button.outlined(
                                  label: 'Ganti File',
                                  height: 38,
                                  fontSize: 12.5,
                                  borderRadius: 10,
                                  borderColor: ColorsApp.gray300,
                                  textColor: ColorsApp.gray700,
                                  onPressed: _pickFile,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Button.outlined(
                                  label: 'Hapus',
                                  height: 38,
                                  fontSize: 12.5,
                                  borderRadius: 10,
                                  borderColor: ColorsApp.primary.withAlpha(110),
                                  textColor: ColorsApp.primary,
                                  onPressed: () {
                                    setState(() {
                                      _pickedFile = null;
                                      _pickedFileSize = null;
                                      _fileTask = null;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 22),

                  BlocConsumer<SubmitTaskBloc, SubmitTaskState>(
                    listener: (context, state) {
                      switch (state) {
                        case SubmitTaskSuccess(:final response):
                          context.showAlertSuccess(
                            message:
                                response.message ?? 'Tugas berhasil dikirim',
                          );
                          context.read<TaskBloc>().add(
                            const TaskEvent.getTasks(),
                          );
                          context.pop();
                          break;
                        case UpdateTaskSuccess(:final response):
                          context.showAlertSuccess(
                            message:
                                response.message ?? 'Tugas berhasil diperbarui',
                          );
                          context.read<TaskBloc>().add(
                            const TaskEvent.getTasks(),
                          );
                          context.pop();
                          break;
                        case ErrorSubmitTask(:final message):
                          context.showAlertError(message: message);
                          break;
                        default:
                          break;
                      }
                    },
                    builder: (context, state) {
                      final isLoading = state is LoadingSubmitTask;
                      return Button.filled(
                        label: 'Kirim Tugas',
                        height: 48,
                        borderRadius: 12,
                        color: ColorsApp.primary,
                        loading: isLoading,
                        disabled: isLoading,
                        icon: const Icon(
                          Icons.send_rounded,
                          color: ColorsApp.white,
                          size: 18,
                        ),
                        onPressed: () {
                          if (!_formKey.currentState!.validate()) return;

                          if (widget.task != null) {
                            context.read<SubmitTaskBloc>().add(
                              SubmitTaskEvent.updateTask(
                                id: widget.task?.id ?? 0,
                                request: CreateTaskRequestModel(
                                  namaTask: _namaTaskController.text.trim(),
                                  linkTask: _linkTaskController.text.trim(),
                                  deskripsi: _deskripsiController.text.trim(),
                                  fileTask: _fileTask,
                                  status: 'Selesai',
                                ),
                              ),
                            );
                          } else {
                            context.read<SubmitTaskBloc>().add(
                              SubmitTaskEvent.submit(
                                CreateTaskRequestModel(
                                  namaTask: _namaTaskController.text.trim(),
                                  linkTask: _linkTaskController.text.trim(),
                                  deskripsi: _deskripsiController.text.trim(),
                                  fileTask: _fileTask,
                                ),
                              ),
                            );
                          }
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
