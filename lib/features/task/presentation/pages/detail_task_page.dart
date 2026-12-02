import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/component/buttons.dart';
import '../../../../core/component/url_launcer.dart';
import '../../../../core/extensions/build_context_ext.dart';
import '../../../../core/style/color/colors_app.dart';
import '../../data/models/response/detail_task_response_model.dart';
import '../bloc/detail_task/detail_task_bloc.dart';
import '../bloc/submit_task/submit_task_bloc.dart';
import '../bloc/task/task_bloc.dart';
import 'create_task_page.dart';

class DetailTaskPage extends StatefulWidget {
  final int taskId;

  const DetailTaskPage({super.key, required this.taskId});

  @override
  State<DetailTaskPage> createState() => _DetailTaskPageState();
}

class _DetailTaskPageState extends State<DetailTaskPage> {
  final _commentFormKey = GlobalKey<FormState>();
  final TextEditingController _commentController = TextEditingController();

  Future<void> _loadData() async {
    context.read<DetailTaskBloc>().add(
      DetailTaskEvent.getDetailTask(widget.taskId),
    );
  }

  void _handleSubmitComment() {
    if (!_commentFormKey.currentState!.validate()) return;
    final comment = _commentController.text.trim();
    if (comment.isEmpty) return;

    context.read<SubmitTaskBloc>().add(
      SubmitTaskEvent.commentTask(taskId: widget.taskId, comment: comment),
    );
  }

  Future<void> _confirmDeleteTask() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: ColorsApp.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Hapus Tugas',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: ColorsApp.gray900,
            ),
          ),
          content: const Text(
            'Apakah Anda yakin ingin menghapus tugas ini? Tindakan ini tidak dapat dibatalkan.',
            style: TextStyle(
              fontSize: 13.5,
              height: 1.45,
              color: ColorsApp.gray600,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: const Text(
                'Batal',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.gray600,
                ),
              ),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              style: TextButton.styleFrom(
                foregroundColor: ColorsApp.primary,
                backgroundColor: const Color(0xFFFEF2F2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Hapus',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;
    context.read<SubmitTaskBloc>().add(
      SubmitTaskEvent.deleteTask(widget.taskId),
    );
  }

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  bool _isDoneStatus(String? status) {
    final normalized = (status ?? '').toLowerCase().trim();
    if (normalized.contains('belum')) return false;
    return normalized.contains('selesai') ||
        normalized.contains('done') ||
        normalized.contains('completed');
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '-';
    return DateFormat('dd MMM yyyy').format(date);
  }

  String _formatCommentDate(String? raw) {
    if (raw == null || raw.trim().isEmpty) return '';
    try {
      final parsed = DateTime.parse(raw).toLocal();
      return DateFormat('dd MMM yyyy, HH:mm').format(parsed);
    } catch (_) {
      return raw;
    }
  }

  String? _deadlineTag(DateTime? deadlineDate, bool isDone) {
    if (isDone || deadlineDate == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final deadline = DateTime(
      deadlineDate.year,
      deadlineDate.month,
      deadlineDate.day,
    );
    final diffDays = deadline.difference(today).inDays;

    if (diffDays < 0) return 'Terlewat';
    if (diffDays <= 1) return 'Segera';
    return null;
  }

  String _getInitials(String? name) {
    final trimmed = (name ?? '').trim();
    if (trimmed.isEmpty) return '?';
    final parts = trimmed.split(RegExp(r'\s+'));
    if (parts.length == 1) {
      return parts.first[0].toUpperCase();
    }
    return '${parts.first[0]}${parts[1][0]}'.toUpperCase();
  }

  Future<void> _openUrl(String rawUrl) async {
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
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      appBar: AppBar(
        title: const Text('Detail Tugas'),
        actions: [
          BlocBuilder<SubmitTaskBloc, SubmitTaskState>(
            builder: (context, state) {
              final isDeleting = state is LoadingDeleteTask;
              if (isDeleting) {
                return const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: ColorsApp.white,
                      ),
                    ),
                  ),
                );
              }
              return IconButton(
                onPressed: _confirmDeleteTask,
                tooltip: 'Hapus Tugas',
                icon: const Icon(Icons.delete_outline_rounded),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              color: ColorsApp.primary,
              onRefresh: _loadData,
              child: BlocBuilder<DetailTaskBloc, DetailTaskState>(
                builder: (context, state) {
                  switch (state) {
                    case LoadingDetailTask():
                      return const Center(
                        child: CircularProgressIndicator(
                          color: ColorsApp.primary,
                        ),
                      );
                    case ErrorDetailTask(:final message):
                      return ListView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(24),
                        children: [
                          const SizedBox(height: 80),
                          Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.error_outline_rounded,
                                  size: 44,
                                  color: ColorsApp.gray400,
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  message,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    color: ColorsApp.gray600,
                                  ),
                                ),
                                const SizedBox(height: 16),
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
                        ],
                      );
                    case DetailTaskSuccess(:final detailTask):
                      final data = detailTask.data;
                      if (data == null) {
                        return ListView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.all(24),
                          children: const [
                            SizedBox(height: 80),
                            Center(
                              child: Text(
                                'Data detail tugas tidak ditemukan',
                                style: TextStyle(
                                  fontSize: 13.5,
                                  color: ColorsApp.gray600,
                                ),
                              ),
                            ),
                          ],
                        );
                      }

                      return _buildContent(data);
                    case _:
                      return const SizedBox.shrink();
                  }
                },
              ),
            ),
          ),
          _buildCommentInputBar(),
        ],
      ),
    );
  }

  Widget _buildCommentInputBar() {
    return Container(
      decoration: const BoxDecoration(
        color: ColorsApp.white,
        border: Border(top: BorderSide(color: ColorsApp.gray200)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: BlocConsumer<SubmitTaskBloc, SubmitTaskState>(
            listener: (context, state) {
              switch (state) {
                case CommentTaskSuccess(:final response):
                  _commentController.clear();
                  FocusScope.of(context).unfocus();
                  context.showAlertSuccess(
                    message: response.message ?? 'Komentar berhasil dikirim',
                  );
                  _loadData();
                  context.read<TaskBloc>().add(const TaskEvent.getTasks());
                  break;
                case ErrorCommentTask(:final message):
                  context.showAlertError(message: message);
                  break;
                case DeleteTaskSuccess(:final message):
                  context.showAlertSuccess(message: message);
                  context.read<TaskBloc>().add(const TaskEvent.getTasks());
                  context.pop();
                  break;
                case ErrorDeleteTask(:final message):
                  context.showAlertError(message: message);
                  break;
                default:
                  break;
              }
            },
            builder: (context, state) {
              final isLoading = state is LoadingCommentTask;

              return Form(
                key: _commentFormKey,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: TextFormField(
                        controller: _commentController,
                        enabled: !isLoading,
                        minLines: 1,
                        maxLines: 4,
                        textInputAction: TextInputAction.newline,
                        style: const TextStyle(
                          fontSize: 13.5,
                          color: ColorsApp.gray900,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Tulis komentar...',
                          hintStyle: const TextStyle(
                            fontSize: 13.5,
                            color: ColorsApp.gray400,
                          ),
                          filled: true,
                          fillColor: const Color(0xFFF8FAFC),
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 11,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: ColorsApp.gray200,
                            ),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: ColorsApp.gray200,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: ColorsApp.primary,
                              width: 1.2,
                            ),
                          ),
                          errorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: ColorsApp.primary,
                            ),
                          ),
                          focusedErrorBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                              color: ColorsApp.primary,
                              width: 1.2,
                            ),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Komentar tidak boleh kosong';
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      width: 44,
                      height: 44,
                      child: Material(
                        color: isLoading
                            ? ColorsApp.primary.withAlpha(150)
                            : ColorsApp.primary,
                        borderRadius: BorderRadius.circular(12),
                        child: InkWell(
                          onTap: isLoading ? null : _handleSubmitComment,
                          borderRadius: BorderRadius.circular(12),
                          child: Center(
                            child: isLoading
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: ColorsApp.white,
                                    ),
                                  )
                                : const Icon(
                                    Icons.send_rounded,
                                    size: 19,
                                    color: ColorsApp.white,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildContent(Data data) {
    final bool isDone = _isDoneStatus(data.status);
    final String? deadlineTag = _deadlineTag(data.deadlineDate, isDone);
    final bool isOverdue = deadlineTag == 'Terlewat';
    final String linkUrl = data.linkTask?.trim() ?? '';
    final String fileUrl = data.fileTaskUrl?.trim() ?? '';
    final String authorName = data.author?.nama?.trim() ?? '';
    final List<Comment> comments = data.comments ?? [];

    return ListView(
      padding: const EdgeInsets.all(16),
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: ColorsApp.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ColorsApp.gray200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: isDone
                          ? const Color(0xFFF0FDF4)
                          : const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(
                      isDone
                          ? Icons.task_alt_rounded
                          : Icons.assignment_outlined,
                      size: 20,
                      color: isDone
                          ? const Color(0xFF15803D)
                          : ColorsApp.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data.namaTask ?? '-',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: ColorsApp.gray900,
                            height: 1.3,
                          ),
                        ),
                        if (authorName.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              const Icon(
                                Icons.person_outline_rounded,
                                size: 13.5,
                                color: ColorsApp.gray400,
                              ),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  authorName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: ColorsApp.gray500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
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
                          : ColorsApp.gray100,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: isDone
                            ? const Color(0xFFBBF7D0)
                            : ColorsApp.gray200,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 6,
                          height: 6,
                          decoration: BoxDecoration(
                            color: isDone
                                ? const Color(0xFF16A34A)
                                : ColorsApp.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          isDone ? 'Selesai' : 'Belum Selesai',
                          style: TextStyle(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: isDone
                                ? const Color(0xFF15803D)
                                : ColorsApp.gray700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              if (data.deadlineDate != null) ...[
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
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
                        size: 14.5,
                        color: isOverdue
                            ? ColorsApp.primary
                            : ColorsApp.gray500,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Deadline: ${_formatDate(data.deadlineDate)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 12.5,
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

              const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Divider(height: 1, color: ColorsApp.gray100),
              ),

              const Text(
                'Deskripsi',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: ColorsApp.gray500,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                (data.deskripsi != null && data.deskripsi!.trim().isNotEmpty)
                    ? data.deskripsi!
                    : 'Tidak ada deskripsi tugas.',
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.5,
                  color:
                      (data.deskripsi != null &&
                          data.deskripsi!.trim().isNotEmpty)
                      ? ColorsApp.gray700
                      : ColorsApp.gray400,
                ),
              ),

              if (linkUrl.isNotEmpty || fileUrl.isNotEmpty) ...[
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14),
                  child: Divider(height: 1, color: ColorsApp.gray100),
                ),
                const Text(
                  'Tautan & Lampiran',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: ColorsApp.gray500,
                  ),
                ),
                const SizedBox(height: 8),
                if (linkUrl.isNotEmpty)
                  _AttachmentTile(
                    icon: Icons.open_in_new_rounded,
                    title: 'Buka Link Tugas',
                    subtitle: linkUrl,
                    onTap: () => _openUrl(linkUrl),
                  ),
                if (linkUrl.isNotEmpty && fileUrl.isNotEmpty)
                  const SizedBox(height: 8),
                if (fileUrl.isNotEmpty)
                  _AttachmentTile(
                    icon: Icons.download_rounded,
                    title: 'Unduh Lampiran File',
                    subtitle: fileUrl,
                    onTap: () => _openUrl(fileUrl),
                  ),
              ],

              if (!isDone) ...[
                const SizedBox(height: 16),
                Button.filled(
                  label: 'Kirim Tugas',
                  height: 44,
                  onPressed: () {
                    context.push(const CreateTaskPage());
                  },
                  color: ColorsApp.primary,
                  borderRadius: 12,
                  icon: const Icon(
                    Icons.send_rounded,
                    size: 16,
                    color: ColorsApp.white,
                  ),
                ),
              ],
            ],
          ),
        ),

        const SizedBox(height: 16),

        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: ColorsApp.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ColorsApp.gray200),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.chat_bubble_outline_rounded,
                    size: 18,
                    color: ColorsApp.primary,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Komentar',
                      style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: ColorsApp.gray900,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFEF2F2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${comments.length}',
                      style: const TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: ColorsApp.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              if (comments.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 24,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8FAFC),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: ColorsApp.gray200),
                  ),
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.forum_outlined,
                        size: 28,
                        color: ColorsApp.gray400,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Belum ada komentar',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: ColorsApp.gray600,
                        ),
                      ),
                    ],
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: comments.length,
                  separatorBuilder: (_, _) =>
                      const Divider(height: 22, color: ColorsApp.gray100),
                  itemBuilder: (context, index) {
                    final item = comments[index];
                    final createdText = _formatCommentDate(item.createdAt);
                    final role = (item.role ?? '').trim();

                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 34,
                          height: 34,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            color: Color(0xFFFEF2F2),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            _getInitials(item.userName),
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: ColorsApp.primary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      item.userName ?? 'Pengguna',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        color: ColorsApp.gray900,
                                      ),
                                    ),
                                  ),
                                  if (role.isNotEmpty) ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 7,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color: ColorsApp.gray100,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        role,
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: ColorsApp.gray600,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              if (createdText.isNotEmpty) ...[
                                const SizedBox(height: 2),
                                Text(
                                  createdText,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: ColorsApp.gray400,
                                  ),
                                ),
                              ],
                              const SizedBox(height: 6),
                              Text(
                                item.comment ?? '-',
                                style: const TextStyle(
                                  fontSize: 13,
                                  height: 1.45,
                                  color: ColorsApp.gray700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

class _AttachmentTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AttachmentTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFC),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: ColorsApp.gray200),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF2F2),
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Icon(icon, size: 17, color: ColorsApp.primary),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: ColorsApp.gray900,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          color: ColorsApp.gray500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 18,
                  color: ColorsApp.gray400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
