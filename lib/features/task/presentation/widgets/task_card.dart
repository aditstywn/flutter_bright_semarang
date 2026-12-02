import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/component/url_launcer.dart';
import '../../../../core/style/color/colors_app.dart';
import '../../data/models/response/task_response_model.dart';

class TaskCard extends StatelessWidget {
  final Task? task;
  final VoidCallback? onTap;
  final VoidCallback? onPendingTap;

  const TaskCard({super.key, this.task, this.onTap, this.onPendingTap});

  bool get _isDone {
    final normalized = (task?.status ?? '').toLowerCase().trim();
    if (normalized.contains('belum')) return false;
    return normalized.contains('selesai') ||
        normalized.contains('done') ||
        normalized.contains('completed');
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('dd MMM yyyy').format(date);
  }

  String _formatCreatedAt(String? raw) {
    if (raw == null || raw.trim().isEmpty) return '';
    try {
      final parsed = DateTime.parse(raw);
      return DateFormat('dd MMM yyyy').format(parsed);
    } catch (_) {
      return raw;
    }
  }

  String? _deadlineTag() {
    if (_isDone || task?.deadlineDate == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final d = task!.deadlineDate!;
    final deadline = DateTime(d.year, d.month, d.day);
    final diffDays = deadline.difference(today).inDays;

    if (diffDays < 0) return 'Terlewat';
    if (diffDays <= 1) return 'Segera';
    return null;
  }

  Future<void> _openUrl(BuildContext context, String rawUrl) async {
    final trimmed = rawUrl.trim();
    if (trimmed.isEmpty) return;
    final normalized =
        trimmed.startsWith('http://') || trimmed.startsWith('https://')
        ? trimmed
        : 'https://$trimmed';
    final uri = Uri.tryParse(normalized);
    if (uri == null) return;
    await UrlLauncer().launchInBrowser(uri, context);
  }

  @override
  Widget build(BuildContext context) {
    final bool isDone = _isDone;
    final String? deadlineTag = _deadlineTag();
    final bool isOverdue = deadlineTag == 'Terlewat';

    final String createdText = _formatCreatedAt(task?.createdAt);
    final String linkUrl = task?.linkTask?.trim() ?? '';
    final String fileUrl = task?.fileTaskUrl is String
        ? (task!.fileTaskUrl as String).trim()
        : '';
    final int commentsCount = task?.commentsCount ?? 0;

    return Container(
      decoration: BoxDecoration(
        color: ColorsApp.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: ColorsApp.gray200),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isDone
                            ? const Color(0xFFF0FDF4)
                            : const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(
                        isDone
                            ? Icons.task_alt_rounded
                            : Icons.assignment_outlined,
                        size: 18,
                        color: isDone
                            ? const Color(0xFF15803D)
                            : ColorsApp.primary,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        task?.namaTask ?? '-',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDone ? ColorsApp.gray500 : ColorsApp.gray900,
                          decoration: isDone
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          decorationColor: ColorsApp.gray400,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: isDone
                            ? const Color(0xFFF0FDF4)
                            : const Color(0xFFFFFBEB),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isDone
                              ? const Color(0xFFBBF7D0)
                              : const Color(0xFFFDE68A),
                        ),
                      ),
                      child: Text(
                        isDone ? 'Selesai' : 'Belum Selesai',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: isDone
                              ? const Color(0xFF15803D)
                              : const Color(0xFFD97706),
                        ),
                      ),
                    ),
                  ],
                ),

                if (task?.deskripsi != null &&
                    task!.deskripsi!.trim().isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    task!.deskripsi!,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: ColorsApp.gray600,
                    ),
                  ),
                ],

                if (task?.deadlineDate != null) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: ColorsApp.gray200),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: isOverdue
                              ? ColorsApp.primary
                              : ColorsApp.gray500,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            'Deadline: ${_formatDate(task?.deadlineDate)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: isOverdue
                                  ? ColorsApp.primary
                                  : ColorsApp.gray700,
                            ),
                          ),
                        ),
                        if (deadlineTag != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            deadlineTag,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: isOverdue
                                  ? ColorsApp.primary
                                  : const Color(0xFFD97706),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 10),

                Row(
                  children: [
                    if (createdText.isNotEmpty) ...[
                      const Icon(
                        Icons.schedule_rounded,
                        size: 13,
                        color: ColorsApp.gray400,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        createdText,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: ColorsApp.gray500,
                        ),
                      ),
                      const SizedBox(width: 10),
                    ],
                    const Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: 13,
                      color: ColorsApp.gray400,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '$commentsCount',
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: ColorsApp.gray500,
                      ),
                    ),
                    const Spacer(),
                    if (!isDone)
                      Material(
                        color: const Color(0xFFFEF2F2),
                        borderRadius: BorderRadius.circular(8),
                        child: InkWell(
                          onTap: onPendingTap,
                          borderRadius: BorderRadius.circular(8),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Kirim tugas',
                                  style: TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: ColorsApp.primary,
                                  ),
                                ),
                                SizedBox(width: 4),
                                Icon(
                                  Icons.arrow_forward_rounded,
                                  size: 13.5,
                                  color: ColorsApp.primary,
                                ),
                              ],
                            ),
                          ),
                        ),
                      )
                    else ...[
                      if (linkUrl.isNotEmpty)
                        _TaskLinkChip(
                          icon: Icons.open_in_new_rounded,
                          label: 'Link',
                          onTap: () => _openUrl(context, linkUrl),
                        ),
                      if (linkUrl.isNotEmpty && fileUrl.isNotEmpty)
                        const SizedBox(width: 6),
                      if (fileUrl.isNotEmpty)
                        _TaskLinkChip(
                          icon: Icons.download_rounded,
                          label: 'File',
                          onTap: () => _openUrl(context, fileUrl),
                        ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TaskLinkChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _TaskLinkChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFFEF2F2),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 13.5, color: ColorsApp.primary),
              const SizedBox(width: 5),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
