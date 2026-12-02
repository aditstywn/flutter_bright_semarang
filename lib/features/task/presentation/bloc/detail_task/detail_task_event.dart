part of 'detail_task_bloc.dart';

@freezed
class DetailTaskEvent with _$DetailTaskEvent {
  const factory DetailTaskEvent.started() = _Started;
  const factory DetailTaskEvent.getDetailTask(int id) = _GetDetailTask;
}
