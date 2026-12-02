// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$TaskEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TaskEvent()';
}


}

/// @nodoc
class $TaskEventCopyWith<$Res>  {
$TaskEventCopyWith(TaskEvent _, $Res Function(TaskEvent) __);
}


/// Adds pattern-matching-related methods to [TaskEvent].
extension TaskEventPatterns on TaskEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _GetTasks value)?  getTasks,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _GetTasks() when getTasks != null:
return getTasks(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _GetTasks value)  getTasks,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _GetTasks():
return getTasks(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _GetTasks value)?  getTasks,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _GetTasks() when getTasks != null:
return getTasks(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function()?  getTasks,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _GetTasks() when getTasks != null:
return getTasks();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function()  getTasks,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _GetTasks():
return getTasks();case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function()?  getTasks,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _GetTasks() when getTasks != null:
return getTasks();case _:
  return null;

}
}

}

/// @nodoc


class _Started implements TaskEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TaskEvent.started()';
}


}




/// @nodoc


class _GetTasks implements TaskEvent {
  const _GetTasks();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetTasks);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TaskEvent.getTasks()';
}


}




/// @nodoc
mixin _$TaskState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TaskState()';
}


}

/// @nodoc
class $TaskStateCopyWith<$Res>  {
$TaskStateCopyWith(TaskState _, $Res Function(TaskState) __);
}


/// Adds pattern-matching-related methods to [TaskState].
extension TaskStatePatterns on TaskState {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( LoadingTask value)?  loadingTask,TResult Function( TaskSuccess value)?  taskSuccess,TResult Function( ErrorTask value)?  errorTask,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingTask() when loadingTask != null:
return loadingTask(_that);case TaskSuccess() when taskSuccess != null:
return taskSuccess(_that);case ErrorTask() when errorTask != null:
return errorTask(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( LoadingTask value)  loadingTask,required TResult Function( TaskSuccess value)  taskSuccess,required TResult Function( ErrorTask value)  errorTask,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case LoadingTask():
return loadingTask(_that);case TaskSuccess():
return taskSuccess(_that);case ErrorTask():
return errorTask(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( LoadingTask value)?  loadingTask,TResult? Function( TaskSuccess value)?  taskSuccess,TResult? Function( ErrorTask value)?  errorTask,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingTask() when loadingTask != null:
return loadingTask(_that);case TaskSuccess() when taskSuccess != null:
return taskSuccess(_that);case ErrorTask() when errorTask != null:
return errorTask(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loadingTask,TResult Function( TaskResponseModel task)?  taskSuccess,TResult Function( String message)?  errorTask,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingTask() when loadingTask != null:
return loadingTask();case TaskSuccess() when taskSuccess != null:
return taskSuccess(_that.task);case ErrorTask() when errorTask != null:
return errorTask(_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loadingTask,required TResult Function( TaskResponseModel task)  taskSuccess,required TResult Function( String message)  errorTask,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case LoadingTask():
return loadingTask();case TaskSuccess():
return taskSuccess(_that.task);case ErrorTask():
return errorTask(_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loadingTask,TResult? Function( TaskResponseModel task)?  taskSuccess,TResult? Function( String message)?  errorTask,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingTask() when loadingTask != null:
return loadingTask();case TaskSuccess() when taskSuccess != null:
return taskSuccess(_that.task);case ErrorTask() when errorTask != null:
return errorTask(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial implements TaskState {
  const Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TaskState.initial()';
}


}




/// @nodoc


class LoadingTask implements TaskState {
  const LoadingTask();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingTask);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'TaskState.loadingTask()';
}


}




/// @nodoc


class TaskSuccess implements TaskState {
  const TaskSuccess(this.task);
  

 final  TaskResponseModel task;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TaskSuccessCopyWith<TaskSuccess> get copyWith => _$TaskSuccessCopyWithImpl<TaskSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is TaskSuccess&&(identical(other.task, task) || other.task == task));
}


@override
int get hashCode {
    return Object.hash(runtimeType,task);
}

@override
String toString() {
    return 'TaskState.taskSuccess(task: $task)';
}


}

/// @nodoc
abstract mixin class $TaskSuccessCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory $TaskSuccessCopyWith(TaskSuccess value, $Res Function(TaskSuccess) _then) = _$TaskSuccessCopyWithImpl;
@useResult
$Res call({
 TaskResponseModel task
});




}
/// @nodoc
class _$TaskSuccessCopyWithImpl<$Res>
    implements $TaskSuccessCopyWith<$Res> {
  _$TaskSuccessCopyWithImpl(this._self, this._then);

  final TaskSuccess _self;
  final $Res Function(TaskSuccess) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? task = null,}) {
  return _then(TaskSuccess(
null == task ? _self.task : task // ignore: cast_nullable_to_non_nullable
as TaskResponseModel,
  ));
}


}

/// @nodoc


class ErrorTask implements TaskState {
  const ErrorTask(this.message);
  

 final  String message;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorTaskCopyWith<ErrorTask> get copyWith => _$ErrorTaskCopyWithImpl<ErrorTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorTask&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'TaskState.errorTask(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorTaskCopyWith<$Res> implements $TaskStateCopyWith<$Res> {
  factory $ErrorTaskCopyWith(ErrorTask value, $Res Function(ErrorTask) _then) = _$ErrorTaskCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorTaskCopyWithImpl<$Res>
    implements $ErrorTaskCopyWith<$Res> {
  _$ErrorTaskCopyWithImpl(this._self, this._then);

  final ErrorTask _self;
  final $Res Function(ErrorTask) _then;

/// Create a copy of TaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorTask(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
