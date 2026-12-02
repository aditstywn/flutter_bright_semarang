import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/component/buttons.dart';
import '../../../../core/extensions/build_context_ext.dart';
import '../../../../core/style/color/colors_app.dart';
import '../../data/models/response/task_response_model.dart';
import '../bloc/task/task_bloc.dart';
import '../widgets/task_card.dart';
import '../widgets/task_statistik_grid.dart';
import 'create_reminder_page.dart';
import 'create_task_page.dart';
import 'detail_task_page.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  Future<void> _loadData() async {
    context.read<TaskBloc>().add(const TaskEvent.getTasks());
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  bool _isDone(Task task) {
    final normalized = (task.status ?? '').toLowerCase().trim();
    if (normalized.contains('belum')) return false;
    return normalized.contains('selesai') ||
        normalized.contains('done') ||
        normalized.contains('completed');
  }

  int _taskPriority(Task task, DateTime today) {
    if (_isDone(task)) return 2;
    final d = task.deadlineDate;
    if (d != null) {
      final deadline = DateTime(d.year, d.month, d.day);
      if (deadline.isBefore(today)) return 0;
    }
    return 1;
  }

  List<Task> _sortTasks(List<Task> rawTasks) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final sorted = List<Task>.from(rawTasks);

    sorted.sort((a, b) {
      final pA = _taskPriority(a, today);
      final pB = _taskPriority(b, today);
      if (pA != pB) return pA.compareTo(pB);

      if (pA < 2) {
        final dA = a.deadlineDate;
        final dB = b.deadlineDate;
        if (dA != null && dB != null) return dA.compareTo(dB);
        if (dA != null) return -1;
        if (dB != null) return 1;
      }
      return 0;
    });

    return sorted;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(title: const Text('Tugas Saya')),
      body: RefreshIndicator(
        color: ColorsApp.primary,
        onRefresh: _loadData,
        child: ListView(
          padding: const EdgeInsets.all(16),
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Row(
              children: [
                Expanded(
                  child: Button.filled(
                    label: 'Buat Tugas',
                    height: 46,
                    onPressed: () {
                      context.push(const CreateTaskPage());
                    },
                    color: ColorsApp.primary,
                    borderRadius: 12,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Button.outlined(
                    label: 'Buat Pengingat',
                    height: 46,
                    onPressed: () {
                      context.push(const CreateReminderPage());
                    },
                    borderColor: ColorsApp.primary,
                    borderRadius: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            BlocBuilder<TaskBloc, TaskState>(
              builder: (context, state) {
                switch (state) {
                  case LoadingTask():
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: ColorsApp.primary,
                        ),
                      ),
                    );
                  case ErrorTask(:final message):
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 48),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              message,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 13.5,
                                color: ColorsApp.gray600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Button.filled(
                              width: 130,
                              label: 'Coba Lagi',
                              onPressed: _loadData,
                              color: ColorsApp.primary,
                              borderRadius: 10,
                            ),
                          ],
                        ),
                      ),
                    );
                  case TaskSuccess(:final task):
                    final statistik = task.data?.statistik;
                    final items = _sortTasks(task.data?.tasks ?? []);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TaskStatistikGrid(statistik: statistik),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            const Icon(
                              Icons.assignment_outlined,
                              size: 19,
                              color: ColorsApp.primary,
                            ),
                            const SizedBox(width: 8),
                            const Expanded(
                              child: Text(
                                'Daftar Tugas Anda',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: ColorsApp.gray900,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF2F2),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${statistik?.totalTasks ?? items.length} Total',
                                style: const TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w700,
                                  color: ColorsApp.primary,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        if (items.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                              vertical: 40,
                              horizontal: 16,
                            ),
                            decoration: BoxDecoration(
                              color: ColorsApp.white,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: ColorsApp.gray200),
                            ),
                            child: const Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.assignment_turned_in_outlined,
                                  size: 40,
                                  color: ColorsApp.gray400,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Belum ada tugas',
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: ColorsApp.gray700,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'Daftar laporan tugas Anda akan muncul di sini.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: ColorsApp.gray500,
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = items[index];
                              return TaskCard(
                                task: item,
                                onTap: item.id == null
                                    ? null
                                    : () {
                                        context.push(
                                          DetailTaskPage(taskId: item.id!),
                                        );
                                      },
                                onPendingTap: () {
                                  context.push(CreateTaskPage(task: item));
                                },
                              );
                            },
                          ),
                      ],
                    );
                  case _:
                    return const SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
