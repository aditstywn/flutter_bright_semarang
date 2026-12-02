part of 'submit_task_bloc.dart';

@freezed
class SubmitTaskEvent with _$SubmitTaskEvent {
  const factory SubmitTaskEvent.started() = _Started;
  const factory SubmitTaskEvent.submit(CreateTaskRequestModel request) =
      _Submit;
  const factory SubmitTaskEvent.commentTask({
    required int taskId,
    required String comment,
  }) = _CommentTask;
  const factory SubmitTaskEvent.updateTask({
    required int id,
    required CreateTaskRequestModel request,
  }) = _UpdateTask;
  const factory SubmitTaskEvent.deleteTask(int id) = _DeleteTask;
  const factory SubmitTaskEvent.createReminder(
    CreateReminderRequestModel request,
  ) = _CreateReminder;
}
