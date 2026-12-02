part of 'task_bloc.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState.initial() = Initial;
  const factory TaskState.loadingTask() = LoadingTask;
  const factory TaskState.taskSuccess(TaskResponseModel task) = TaskSuccess;
  const factory TaskState.errorTask(String message) = ErrorTask;
}
