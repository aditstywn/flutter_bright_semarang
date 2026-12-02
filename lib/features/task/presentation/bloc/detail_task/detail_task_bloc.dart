import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../data/datasource/task_remote_datasource.dart';
import '../../../data/models/response/detail_task_response_model.dart';

part 'detail_task_event.dart';
part 'detail_task_state.dart';
part 'detail_task_bloc.freezed.dart';

class DetailTaskBloc extends Bloc<DetailTaskEvent, DetailTaskState> {
  final TaskRemoteDatasource _taskRemoteDatasource;

  DetailTaskBloc(this._taskRemoteDatasource) : super(Initial()) {
    on<_GetDetailTask>((event, emit) async {
      emit(LoadingDetailTask());
      final result = await _taskRemoteDatasource.getDetailTask(event.id);
      result.fold(
        (error) => emit(ErrorDetailTask(error)),
        (detailTask) => emit(DetailTaskSuccess(detailTask)),
      );
    });
  }
}
