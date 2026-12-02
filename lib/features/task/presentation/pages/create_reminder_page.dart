import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/component/buttons.dart';
import '../../../../core/component/custom_textformfield.dart';
import '../../../../core/extensions/build_context_ext.dart';
import '../../../../core/style/color/colors_app.dart';
import '../../data/models/request/create_reminder_reaquest_model.dart';
import '../bloc/submit_task/submit_task_bloc.dart';
import '../bloc/task/task_bloc.dart';

class CreateReminderPage extends StatefulWidget {
  const CreateReminderPage({super.key});

  @override
  State<CreateReminderPage> createState() => _CreateReminderPageState();
}

class _CreateReminderPageState extends State<CreateReminderPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _deadlineController = TextEditingController();
  final TextEditingController _keteranganController = TextEditingController();

  DateTime _deadlineDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _deadlineController.text = DateFormat('dd/MM/yyyy').format(_deadlineDate);
  }

  Future<void> _pickDeadlineDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadlineDate,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 3),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: ColorsApp.primary,
              onPrimary: ColorsApp.white,
              onSurface: ColorsApp.gray900,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked == null) return;

    setState(() {
      _deadlineDate = picked;
      _deadlineController.text = DateFormat('dd/MM/yyyy').format(picked);
    });
  }

  void _handleSubmit() {
    if (!_formKey.currentState!.validate()) return;

    final request = CreateReminderRequestModel(
      nama: _namaController.text.trim(),
      deadline: _deadlineDate,
      keterangan: _keteranganController.text.trim(),
    );

    context.read<SubmitTaskBloc>().add(SubmitTaskEvent.createReminder(request));
  }

  @override
  void dispose() {
    _namaController.dispose();
    _deadlineController.dispose();
    _keteranganController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(title: const Text('Buat Pengingat')),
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
                  Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFEF2F2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.notifications_active_outlined,
                          size: 20,
                          color: ColorsApp.primary,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Form Pengingat Tugas',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: ColorsApp.gray900,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Atur pengingat agar tenggat tugas tidak terlewat.',
                              style: TextStyle(
                                fontSize: 12,
                                color: ColorsApp.gray500,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(height: 1, color: ColorsApp.gray100),
                  ),

                  CustomTextFormField(
                    controller: _namaController,
                    label: 'Nama Pengingat',
                    isRequired: true,
                    hintText: 'Contoh: Kumpulkan Laporan Mingguan',
                    prefixIcon: const Icon(
                      Icons.notifications_none_rounded,
                      size: 19,
                      color: ColorsApp.gray400,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama pengingat tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 14),

                  GestureDetector(
                    onTap: _pickDeadlineDate,
                    child: AbsorbPointer(
                      child: CustomTextFormField(
                        controller: _deadlineController,
                        label: 'Tanggal Deadline',
                        isRequired: true,
                        hintText: 'Pilih tanggal deadline',
                        readOnly: true,
                        fillColor: ColorsApp.white,
                        prefixIcon: const Icon(
                          Icons.event_outlined,
                          size: 19,
                          color: ColorsApp.gray400,
                        ),
                        suffixIcon: const Icon(
                          Icons.calendar_today_outlined,
                          size: 18,
                          color: ColorsApp.gray500,
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Tanggal deadline tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),

                  CustomTextFormField(
                    controller: _keteranganController,
                    label: 'Keterangan',
                    isRequired: true,
                    hintText: 'Tulis catatan atau detail pengingat...',
                    maxLines: 4,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Keterangan tidak boleh kosong';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 22),

                  BlocConsumer<SubmitTaskBloc, SubmitTaskState>(
                    listener: (context, state) {
                      switch (state) {
                        case CreateReminderSuccess(:final response):
                          context.showAlertSuccess(
                            message:
                                response.message ?? 'Pengingat berhasil dibuat',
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
                        label: 'Simpan Pengingat',
                        height: 48,
                        borderRadius: 12,
                        color: ColorsApp.primary,
                        loading: isLoading,
                        disabled: isLoading,
                        icon: const Icon(
                          Icons.notifications_active_rounded,
                          color: ColorsApp.white,
                          size: 18,
                        ),
                        onPressed: _handleSubmit,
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
