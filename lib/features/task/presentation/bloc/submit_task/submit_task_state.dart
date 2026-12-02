part of 'submit_task_bloc.dart';

@freezed
class SubmitTaskState with _$SubmitTaskState {
  const factory SubmitTaskState.initial() = Initial;
  const factory SubmitTaskState.loadingSubmitTask() = LoadingSubmitTask;
  const factory SubmitTaskState.submitTaskSuccess(
    CreateTaskResponseModel response,
  ) = SubmitTaskSuccess;
  const factory SubmitTaskState.errorSubmitTask(String message) =
      ErrorSubmitTask;
  const factory SubmitTaskState.loadingCommentTask() = LoadingCommentTask;
  const factory SubmitTaskState.commentTaskSuccess(
    CommentTaskResponseModel response,
  ) = CommentTaskSuccess;
  const factory SubmitTaskState.errorCommentTask(String message) =
      ErrorCommentTask;
  const factory SubmitTaskState.updateTaskSuccess(
    CreateTaskResponseModel response,
  ) = UpdateTaskSuccess;
  const factory SubmitTaskState.loadingDeleteTask() = LoadingDeleteTask;
  const factory SubmitTaskState.deleteTaskSuccess(String message) =
      DeleteTaskSuccess;
  const factory SubmitTaskState.errorDeleteTask(String message) =
      ErrorDeleteTask;
  const factory SubmitTaskState.createReminderSuccess(
    CreateReminderResponseModel response,
  ) = CreateReminderSuccess;
}
