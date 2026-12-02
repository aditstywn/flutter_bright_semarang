part of 'detail_task_bloc.dart';

@freezed
class DetailTaskState with _$DetailTaskState {
  const factory DetailTaskState.initial() = Initial;
  const factory DetailTaskState.loadingDetailTask() = LoadingDetailTask;
  const factory DetailTaskState.detailTaskSuccess(
    DetailTaskResponseModel detailTask,
  ) = DetailTaskSuccess;
  const factory DetailTaskState.errorDetailTask(String message) =
      ErrorDetailTask;
}
