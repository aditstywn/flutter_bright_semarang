import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/datasource/task_remote_datasource.dart';
import '../../../data/models/response/task_response_model.dart';

part 'task_event.dart';
part 'task_state.dart';
part 'task_bloc.freezed.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRemoteDatasource _taskRemoteDatasource;

  TaskBloc(this._taskRemoteDatasource) : super(Initial()) {
    on<_GetTasks>((event, emit) async {
      emit(LoadingTask());
      final result = await _taskRemoteDatasource.getTasks();
      result.fold(
        (error) => emit(ErrorTask(error)),
        (task) => emit(TaskSuccess(task)),
      );
    });
  }
}
