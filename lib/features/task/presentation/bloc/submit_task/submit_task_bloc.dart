import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/datasource/task_remote_datasource.dart';
import '../../../data/models/request/create_reminder_reaquest_model.dart';
import '../../../data/models/request/create_task_request_model.dart';
import '../../../data/models/response/comment_task_response_model.dart';
import '../../../data/models/response/create_reminder_response_model.dart';
import '../../../data/models/response/create_task_response_model.dart';

part 'submit_task_event.dart';
part 'submit_task_state.dart';
part 'submit_task_bloc.freezed.dart';

class SubmitTaskBloc extends Bloc<SubmitTaskEvent, SubmitTaskState> {
  final TaskRemoteDatasource _taskRemoteDatasource;

  SubmitTaskBloc(this._taskRemoteDatasource) : super(Initial()) {
    on<_Submit>((event, emit) async {
      emit(LoadingSubmitTask());
      final result = await _taskRemoteDatasource.createTask(event.request);
      result.fold(
        (error) => emit(ErrorSubmitTask(error)),
        (response) => emit(SubmitTaskSuccess(response)),
      );
    });

    on<_CommentTask>((event, emit) async {
      emit(LoadingCommentTask());
      final result = await _taskRemoteDatasource.commentTask(
        taskId: event.taskId,
        comment: event.comment,
      );
      result.fold(
        (error) => emit(ErrorCommentTask(error)),
        (response) => emit(CommentTaskSuccess(response)),
      );
    });

    on<_UpdateTask>((event, emit) async {
      emit(LoadingSubmitTask());
      final result = await _taskRemoteDatasource.updateTask(
        id: event.id,
        request: event.request,
      );
      result.fold(
        (error) => emit(ErrorSubmitTask(error)),
        (response) => emit(UpdateTaskSuccess(response)),
      );
    });

    on<_DeleteTask>((event, emit) async {
      emit(LoadingDeleteTask());
      final result = await _taskRemoteDatasource.deleteTask(event.id);
      result.fold(
        (error) => emit(ErrorDeleteTask(error)),
        (message) => emit(DeleteTaskSuccess(message)),
      );
    });

    on<_CreateReminder>((event, emit) async {
      emit(LoadingSubmitTask());
      final result = await _taskRemoteDatasource.createReminder(event.request);
      result.fold(
        (error) => emit(ErrorSubmitTask(error)),
        (response) => emit(CreateReminderSuccess(response)),
      );
    });
  }
}
