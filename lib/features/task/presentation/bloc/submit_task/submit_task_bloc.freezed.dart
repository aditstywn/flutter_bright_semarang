// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'submit_task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SubmitTaskEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitTaskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubmitTaskEvent()';
}


}

/// @nodoc
class $SubmitTaskEventCopyWith<$Res>  {
$SubmitTaskEventCopyWith(SubmitTaskEvent _, $Res Function(SubmitTaskEvent) __);
}


/// Adds pattern-matching-related methods to [SubmitTaskEvent].
extension SubmitTaskEventPatterns on SubmitTaskEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _Submit value)?  submit,TResult Function( _CommentTask value)?  commentTask,TResult Function( _UpdateTask value)?  updateTask,TResult Function( _DeleteTask value)?  deleteTask,TResult Function( _CreateReminder value)?  createReminder,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Submit() when submit != null:
return submit(_that);case _CommentTask() when commentTask != null:
return commentTask(_that);case _UpdateTask() when updateTask != null:
return updateTask(_that);case _DeleteTask() when deleteTask != null:
return deleteTask(_that);case _CreateReminder() when createReminder != null:
return createReminder(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _Submit value)  submit,required TResult Function( _CommentTask value)  commentTask,required TResult Function( _UpdateTask value)  updateTask,required TResult Function( _DeleteTask value)  deleteTask,required TResult Function( _CreateReminder value)  createReminder,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _Submit():
return submit(_that);case _CommentTask():
return commentTask(_that);case _UpdateTask():
return updateTask(_that);case _DeleteTask():
return deleteTask(_that);case _CreateReminder():
return createReminder(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _Submit value)?  submit,TResult? Function( _CommentTask value)?  commentTask,TResult? Function( _UpdateTask value)?  updateTask,TResult? Function( _DeleteTask value)?  deleteTask,TResult? Function( _CreateReminder value)?  createReminder,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _Submit() when submit != null:
return submit(_that);case _CommentTask() when commentTask != null:
return commentTask(_that);case _UpdateTask() when updateTask != null:
return updateTask(_that);case _DeleteTask() when deleteTask != null:
return deleteTask(_that);case _CreateReminder() when createReminder != null:
return createReminder(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( CreateTaskRequestModel request)?  submit,TResult Function( int taskId,  String comment)?  commentTask,TResult Function( int id,  CreateTaskRequestModel request)?  updateTask,TResult Function( int id)?  deleteTask,TResult Function( CreateReminderRequestModel request)?  createReminder,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Submit() when submit != null:
return submit(_that.request);case _CommentTask() when commentTask != null:
return commentTask(_that.taskId,_that.comment);case _UpdateTask() when updateTask != null:
return updateTask(_that.id,_that.request);case _DeleteTask() when deleteTask != null:
return deleteTask(_that.id);case _CreateReminder() when createReminder != null:
return createReminder(_that.request);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( CreateTaskRequestModel request)  submit,required TResult Function( int taskId,  String comment)  commentTask,required TResult Function( int id,  CreateTaskRequestModel request)  updateTask,required TResult Function( int id)  deleteTask,required TResult Function( CreateReminderRequestModel request)  createReminder,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _Submit():
return submit(_that.request);case _CommentTask():
return commentTask(_that.taskId,_that.comment);case _UpdateTask():
return updateTask(_that.id,_that.request);case _DeleteTask():
return deleteTask(_that.id);case _CreateReminder():
return createReminder(_that.request);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( CreateTaskRequestModel request)?  submit,TResult? Function( int taskId,  String comment)?  commentTask,TResult? Function( int id,  CreateTaskRequestModel request)?  updateTask,TResult? Function( int id)?  deleteTask,TResult? Function( CreateReminderRequestModel request)?  createReminder,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _Submit() when submit != null:
return submit(_that.request);case _CommentTask() when commentTask != null:
return commentTask(_that.taskId,_that.comment);case _UpdateTask() when updateTask != null:
return updateTask(_that.id,_that.request);case _DeleteTask() when deleteTask != null:
return deleteTask(_that.id);case _CreateReminder() when createReminder != null:
return createReminder(_that.request);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements SubmitTaskEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubmitTaskEvent.started()';
}


}




/// @nodoc


class _Submit implements SubmitTaskEvent {
  const _Submit(this.request);
  

 final  CreateTaskRequestModel request;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SubmitCopyWith<_Submit> get copyWith => __$SubmitCopyWithImpl<_Submit>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Submit&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'SubmitTaskEvent.submit(request: $request)';
}


}

/// @nodoc
abstract mixin class _$SubmitCopyWith<$Res> implements $SubmitTaskEventCopyWith<$Res> {
  factory _$SubmitCopyWith(_Submit value, $Res Function(_Submit) _then) = __$SubmitCopyWithImpl;
@useResult
$Res call({
 CreateTaskRequestModel request
});




}
/// @nodoc
class __$SubmitCopyWithImpl<$Res>
    implements _$SubmitCopyWith<$Res> {
  __$SubmitCopyWithImpl(this._self, this._then);

  final _Submit _self;
  final $Res Function(_Submit) _then;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_Submit(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CreateTaskRequestModel,
  ));
}


}

/// @nodoc


class _CommentTask implements SubmitTaskEvent {
  const _CommentTask({required this.taskId, required this.comment});
  

 final  int taskId;
 final  String comment;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommentTaskCopyWith<_CommentTask> get copyWith => __$CommentTaskCopyWithImpl<_CommentTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommentTask&&(identical(other.taskId, taskId) || other.taskId == taskId)&&(identical(other.comment, comment) || other.comment == comment));
}


@override
int get hashCode {
    return Object.hash(runtimeType,taskId,comment);
}

@override
String toString() {
    return 'SubmitTaskEvent.commentTask(taskId: $taskId, comment: $comment)';
}


}

/// @nodoc
abstract mixin class _$CommentTaskCopyWith<$Res> implements $SubmitTaskEventCopyWith<$Res> {
  factory _$CommentTaskCopyWith(_CommentTask value, $Res Function(_CommentTask) _then) = __$CommentTaskCopyWithImpl;
@useResult
$Res call({
 int taskId, String comment
});




}
/// @nodoc
class __$CommentTaskCopyWithImpl<$Res>
    implements _$CommentTaskCopyWith<$Res> {
  __$CommentTaskCopyWithImpl(this._self, this._then);

  final _CommentTask _self;
  final $Res Function(_CommentTask) _then;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? taskId = null,Object? comment = null,}) {
  return _then(_CommentTask(
taskId: null == taskId ? _self.taskId : taskId // ignore: cast_nullable_to_non_nullable
as int,comment: null == comment ? _self.comment : comment // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class _UpdateTask implements SubmitTaskEvent {
  const _UpdateTask({required this.id, required this.request});
  

 final  int id;
 final  CreateTaskRequestModel request;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateTaskCopyWith<_UpdateTask> get copyWith => __$UpdateTaskCopyWithImpl<_UpdateTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateTask&&(identical(other.id, id) || other.id == id)&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,request);
}

@override
String toString() {
    return 'SubmitTaskEvent.updateTask(id: $id, request: $request)';
}


}

/// @nodoc
abstract mixin class _$UpdateTaskCopyWith<$Res> implements $SubmitTaskEventCopyWith<$Res> {
  factory _$UpdateTaskCopyWith(_UpdateTask value, $Res Function(_UpdateTask) _then) = __$UpdateTaskCopyWithImpl;
@useResult
$Res call({
 int id, CreateTaskRequestModel request
});




}
/// @nodoc
class __$UpdateTaskCopyWithImpl<$Res>
    implements _$UpdateTaskCopyWith<$Res> {
  __$UpdateTaskCopyWithImpl(this._self, this._then);

  final _UpdateTask _self;
  final $Res Function(_UpdateTask) _then;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,Object? request = null,}) {
  return _then(_UpdateTask(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,request: null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CreateTaskRequestModel,
  ));
}


}

/// @nodoc


class _DeleteTask implements SubmitTaskEvent {
  const _DeleteTask(this.id);
  

 final  int id;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeleteTaskCopyWith<_DeleteTask> get copyWith => __$DeleteTaskCopyWithImpl<_DeleteTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeleteTask&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'SubmitTaskEvent.deleteTask(id: $id)';
}


}

/// @nodoc
abstract mixin class _$DeleteTaskCopyWith<$Res> implements $SubmitTaskEventCopyWith<$Res> {
  factory _$DeleteTaskCopyWith(_DeleteTask value, $Res Function(_DeleteTask) _then) = __$DeleteTaskCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$DeleteTaskCopyWithImpl<$Res>
    implements _$DeleteTaskCopyWith<$Res> {
  __$DeleteTaskCopyWithImpl(this._self, this._then);

  final _DeleteTask _self;
  final $Res Function(_DeleteTask) _then;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_DeleteTask(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CreateReminder implements SubmitTaskEvent {
  const _CreateReminder(this.request);
  

 final  CreateReminderRequestModel request;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreateReminderCopyWith<_CreateReminder> get copyWith => __$CreateReminderCopyWithImpl<_CreateReminder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreateReminder&&(identical(other.request, request) || other.request == request));
}


@override
int get hashCode {
    return Object.hash(runtimeType,request);
}

@override
String toString() {
    return 'SubmitTaskEvent.createReminder(request: $request)';
}


}

/// @nodoc
abstract mixin class _$CreateReminderCopyWith<$Res> implements $SubmitTaskEventCopyWith<$Res> {
  factory _$CreateReminderCopyWith(_CreateReminder value, $Res Function(_CreateReminder) _then) = __$CreateReminderCopyWithImpl;
@useResult
$Res call({
 CreateReminderRequestModel request
});




}
/// @nodoc
class __$CreateReminderCopyWithImpl<$Res>
    implements _$CreateReminderCopyWith<$Res> {
  __$CreateReminderCopyWithImpl(this._self, this._then);

  final _CreateReminder _self;
  final $Res Function(_CreateReminder) _then;

/// Create a copy of SubmitTaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? request = null,}) {
  return _then(_CreateReminder(
null == request ? _self.request : request // ignore: cast_nullable_to_non_nullable
as CreateReminderRequestModel,
  ));
}


}

/// @nodoc
mixin _$SubmitTaskState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitTaskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubmitTaskState()';
}


}

/// @nodoc
class $SubmitTaskStateCopyWith<$Res>  {
$SubmitTaskStateCopyWith(SubmitTaskState _, $Res Function(SubmitTaskState) __);
}


/// Adds pattern-matching-related methods to [SubmitTaskState].
extension SubmitTaskStatePatterns on SubmitTaskState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( LoadingSubmitTask value)?  loadingSubmitTask,TResult Function( SubmitTaskSuccess value)?  submitTaskSuccess,TResult Function( ErrorSubmitTask value)?  errorSubmitTask,TResult Function( LoadingCommentTask value)?  loadingCommentTask,TResult Function( CommentTaskSuccess value)?  commentTaskSuccess,TResult Function( ErrorCommentTask value)?  errorCommentTask,TResult Function( UpdateTaskSuccess value)?  updateTaskSuccess,TResult Function( LoadingDeleteTask value)?  loadingDeleteTask,TResult Function( DeleteTaskSuccess value)?  deleteTaskSuccess,TResult Function( ErrorDeleteTask value)?  errorDeleteTask,TResult Function( CreateReminderSuccess value)?  createReminderSuccess,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingSubmitTask() when loadingSubmitTask != null:
return loadingSubmitTask(_that);case SubmitTaskSuccess() when submitTaskSuccess != null:
return submitTaskSuccess(_that);case ErrorSubmitTask() when errorSubmitTask != null:
return errorSubmitTask(_that);case LoadingCommentTask() when loadingCommentTask != null:
return loadingCommentTask(_that);case CommentTaskSuccess() when commentTaskSuccess != null:
return commentTaskSuccess(_that);case ErrorCommentTask() when errorCommentTask != null:
return errorCommentTask(_that);case UpdateTaskSuccess() when updateTaskSuccess != null:
return updateTaskSuccess(_that);case LoadingDeleteTask() when loadingDeleteTask != null:
return loadingDeleteTask(_that);case DeleteTaskSuccess() when deleteTaskSuccess != null:
return deleteTaskSuccess(_that);case ErrorDeleteTask() when errorDeleteTask != null:
return errorDeleteTask(_that);case CreateReminderSuccess() when createReminderSuccess != null:
return createReminderSuccess(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( LoadingSubmitTask value)  loadingSubmitTask,required TResult Function( SubmitTaskSuccess value)  submitTaskSuccess,required TResult Function( ErrorSubmitTask value)  errorSubmitTask,required TResult Function( LoadingCommentTask value)  loadingCommentTask,required TResult Function( CommentTaskSuccess value)  commentTaskSuccess,required TResult Function( ErrorCommentTask value)  errorCommentTask,required TResult Function( UpdateTaskSuccess value)  updateTaskSuccess,required TResult Function( LoadingDeleteTask value)  loadingDeleteTask,required TResult Function( DeleteTaskSuccess value)  deleteTaskSuccess,required TResult Function( ErrorDeleteTask value)  errorDeleteTask,required TResult Function( CreateReminderSuccess value)  createReminderSuccess,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case LoadingSubmitTask():
return loadingSubmitTask(_that);case SubmitTaskSuccess():
return submitTaskSuccess(_that);case ErrorSubmitTask():
return errorSubmitTask(_that);case LoadingCommentTask():
return loadingCommentTask(_that);case CommentTaskSuccess():
return commentTaskSuccess(_that);case ErrorCommentTask():
return errorCommentTask(_that);case UpdateTaskSuccess():
return updateTaskSuccess(_that);case LoadingDeleteTask():
return loadingDeleteTask(_that);case DeleteTaskSuccess():
return deleteTaskSuccess(_that);case ErrorDeleteTask():
return errorDeleteTask(_that);case CreateReminderSuccess():
return createReminderSuccess(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( LoadingSubmitTask value)?  loadingSubmitTask,TResult? Function( SubmitTaskSuccess value)?  submitTaskSuccess,TResult? Function( ErrorSubmitTask value)?  errorSubmitTask,TResult? Function( LoadingCommentTask value)?  loadingCommentTask,TResult? Function( CommentTaskSuccess value)?  commentTaskSuccess,TResult? Function( ErrorCommentTask value)?  errorCommentTask,TResult? Function( UpdateTaskSuccess value)?  updateTaskSuccess,TResult? Function( LoadingDeleteTask value)?  loadingDeleteTask,TResult? Function( DeleteTaskSuccess value)?  deleteTaskSuccess,TResult? Function( ErrorDeleteTask value)?  errorDeleteTask,TResult? Function( CreateReminderSuccess value)?  createReminderSuccess,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingSubmitTask() when loadingSubmitTask != null:
return loadingSubmitTask(_that);case SubmitTaskSuccess() when submitTaskSuccess != null:
return submitTaskSuccess(_that);case ErrorSubmitTask() when errorSubmitTask != null:
return errorSubmitTask(_that);case LoadingCommentTask() when loadingCommentTask != null:
return loadingCommentTask(_that);case CommentTaskSuccess() when commentTaskSuccess != null:
return commentTaskSuccess(_that);case ErrorCommentTask() when errorCommentTask != null:
return errorCommentTask(_that);case UpdateTaskSuccess() when updateTaskSuccess != null:
return updateTaskSuccess(_that);case LoadingDeleteTask() when loadingDeleteTask != null:
return loadingDeleteTask(_that);case DeleteTaskSuccess() when deleteTaskSuccess != null:
return deleteTaskSuccess(_that);case ErrorDeleteTask() when errorDeleteTask != null:
return errorDeleteTask(_that);case CreateReminderSuccess() when createReminderSuccess != null:
return createReminderSuccess(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loadingSubmitTask,TResult Function( CreateTaskResponseModel response)?  submitTaskSuccess,TResult Function( String message)?  errorSubmitTask,TResult Function()?  loadingCommentTask,TResult Function( CommentTaskResponseModel response)?  commentTaskSuccess,TResult Function( String message)?  errorCommentTask,TResult Function( CreateTaskResponseModel response)?  updateTaskSuccess,TResult Function()?  loadingDeleteTask,TResult Function( String message)?  deleteTaskSuccess,TResult Function( String message)?  errorDeleteTask,TResult Function( CreateReminderResponseModel response)?  createReminderSuccess,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingSubmitTask() when loadingSubmitTask != null:
return loadingSubmitTask();case SubmitTaskSuccess() when submitTaskSuccess != null:
return submitTaskSuccess(_that.response);case ErrorSubmitTask() when errorSubmitTask != null:
return errorSubmitTask(_that.message);case LoadingCommentTask() when loadingCommentTask != null:
return loadingCommentTask();case CommentTaskSuccess() when commentTaskSuccess != null:
return commentTaskSuccess(_that.response);case ErrorCommentTask() when errorCommentTask != null:
return errorCommentTask(_that.message);case UpdateTaskSuccess() when updateTaskSuccess != null:
return updateTaskSuccess(_that.response);case LoadingDeleteTask() when loadingDeleteTask != null:
return loadingDeleteTask();case DeleteTaskSuccess() when deleteTaskSuccess != null:
return deleteTaskSuccess(_that.message);case ErrorDeleteTask() when errorDeleteTask != null:
return errorDeleteTask(_that.message);case CreateReminderSuccess() when createReminderSuccess != null:
return createReminderSuccess(_that.response);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loadingSubmitTask,required TResult Function( CreateTaskResponseModel response)  submitTaskSuccess,required TResult Function( String message)  errorSubmitTask,required TResult Function()  loadingCommentTask,required TResult Function( CommentTaskResponseModel response)  commentTaskSuccess,required TResult Function( String message)  errorCommentTask,required TResult Function( CreateTaskResponseModel response)  updateTaskSuccess,required TResult Function()  loadingDeleteTask,required TResult Function( String message)  deleteTaskSuccess,required TResult Function( String message)  errorDeleteTask,required TResult Function( CreateReminderResponseModel response)  createReminderSuccess,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case LoadingSubmitTask():
return loadingSubmitTask();case SubmitTaskSuccess():
return submitTaskSuccess(_that.response);case ErrorSubmitTask():
return errorSubmitTask(_that.message);case LoadingCommentTask():
return loadingCommentTask();case CommentTaskSuccess():
return commentTaskSuccess(_that.response);case ErrorCommentTask():
return errorCommentTask(_that.message);case UpdateTaskSuccess():
return updateTaskSuccess(_that.response);case LoadingDeleteTask():
return loadingDeleteTask();case DeleteTaskSuccess():
return deleteTaskSuccess(_that.message);case ErrorDeleteTask():
return errorDeleteTask(_that.message);case CreateReminderSuccess():
return createReminderSuccess(_that.response);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loadingSubmitTask,TResult? Function( CreateTaskResponseModel response)?  submitTaskSuccess,TResult? Function( String message)?  errorSubmitTask,TResult? Function()?  loadingCommentTask,TResult? Function( CommentTaskResponseModel response)?  commentTaskSuccess,TResult? Function( String message)?  errorCommentTask,TResult? Function( CreateTaskResponseModel response)?  updateTaskSuccess,TResult? Function()?  loadingDeleteTask,TResult? Function( String message)?  deleteTaskSuccess,TResult? Function( String message)?  errorDeleteTask,TResult? Function( CreateReminderResponseModel response)?  createReminderSuccess,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingSubmitTask() when loadingSubmitTask != null:
return loadingSubmitTask();case SubmitTaskSuccess() when submitTaskSuccess != null:
return submitTaskSuccess(_that.response);case ErrorSubmitTask() when errorSubmitTask != null:
return errorSubmitTask(_that.message);case LoadingCommentTask() when loadingCommentTask != null:
return loadingCommentTask();case CommentTaskSuccess() when commentTaskSuccess != null:
return commentTaskSuccess(_that.response);case ErrorCommentTask() when errorCommentTask != null:
return errorCommentTask(_that.message);case UpdateTaskSuccess() when updateTaskSuccess != null:
return updateTaskSuccess(_that.response);case LoadingDeleteTask() when loadingDeleteTask != null:
return loadingDeleteTask();case DeleteTaskSuccess() when deleteTaskSuccess != null:
return deleteTaskSuccess(_that.message);case ErrorDeleteTask() when errorDeleteTask != null:
return errorDeleteTask(_that.message);case CreateReminderSuccess() when createReminderSuccess != null:
return createReminderSuccess(_that.response);case _:
  return null;

}
}

}

/// @nodoc


class Initial implements SubmitTaskState {
  const Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubmitTaskState.initial()';
}


}




/// @nodoc


class LoadingSubmitTask implements SubmitTaskState {
  const LoadingSubmitTask();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingSubmitTask);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubmitTaskState.loadingSubmitTask()';
}


}




/// @nodoc


class SubmitTaskSuccess implements SubmitTaskState {
  const SubmitTaskSuccess(this.response);
  

 final  CreateTaskResponseModel response;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SubmitTaskSuccessCopyWith<SubmitTaskSuccess> get copyWith => _$SubmitTaskSuccessCopyWithImpl<SubmitTaskSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SubmitTaskSuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode {
    return Object.hash(runtimeType,response);
}

@override
String toString() {
    return 'SubmitTaskState.submitTaskSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class $SubmitTaskSuccessCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $SubmitTaskSuccessCopyWith(SubmitTaskSuccess value, $Res Function(SubmitTaskSuccess) _then) = _$SubmitTaskSuccessCopyWithImpl;
@useResult
$Res call({
 CreateTaskResponseModel response
});




}
/// @nodoc
class _$SubmitTaskSuccessCopyWithImpl<$Res>
    implements $SubmitTaskSuccessCopyWith<$Res> {
  _$SubmitTaskSuccessCopyWithImpl(this._self, this._then);

  final SubmitTaskSuccess _self;
  final $Res Function(SubmitTaskSuccess) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(SubmitTaskSuccess(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateTaskResponseModel,
  ));
}


}

/// @nodoc


class ErrorSubmitTask implements SubmitTaskState {
  const ErrorSubmitTask(this.message);
  

 final  String message;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorSubmitTaskCopyWith<ErrorSubmitTask> get copyWith => _$ErrorSubmitTaskCopyWithImpl<ErrorSubmitTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorSubmitTask&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'SubmitTaskState.errorSubmitTask(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorSubmitTaskCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $ErrorSubmitTaskCopyWith(ErrorSubmitTask value, $Res Function(ErrorSubmitTask) _then) = _$ErrorSubmitTaskCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorSubmitTaskCopyWithImpl<$Res>
    implements $ErrorSubmitTaskCopyWith<$Res> {
  _$ErrorSubmitTaskCopyWithImpl(this._self, this._then);

  final ErrorSubmitTask _self;
  final $Res Function(ErrorSubmitTask) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorSubmitTask(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class LoadingCommentTask implements SubmitTaskState {
  const LoadingCommentTask();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingCommentTask);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubmitTaskState.loadingCommentTask()';
}


}




/// @nodoc


class CommentTaskSuccess implements SubmitTaskState {
  const CommentTaskSuccess(this.response);
  

 final  CommentTaskResponseModel response;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommentTaskSuccessCopyWith<CommentTaskSuccess> get copyWith => _$CommentTaskSuccessCopyWithImpl<CommentTaskSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CommentTaskSuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode {
    return Object.hash(runtimeType,response);
}

@override
String toString() {
    return 'SubmitTaskState.commentTaskSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class $CommentTaskSuccessCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $CommentTaskSuccessCopyWith(CommentTaskSuccess value, $Res Function(CommentTaskSuccess) _then) = _$CommentTaskSuccessCopyWithImpl;
@useResult
$Res call({
 CommentTaskResponseModel response
});




}
/// @nodoc
class _$CommentTaskSuccessCopyWithImpl<$Res>
    implements $CommentTaskSuccessCopyWith<$Res> {
  _$CommentTaskSuccessCopyWithImpl(this._self, this._then);

  final CommentTaskSuccess _self;
  final $Res Function(CommentTaskSuccess) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(CommentTaskSuccess(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CommentTaskResponseModel,
  ));
}


}

/// @nodoc


class ErrorCommentTask implements SubmitTaskState {
  const ErrorCommentTask(this.message);
  

 final  String message;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorCommentTaskCopyWith<ErrorCommentTask> get copyWith => _$ErrorCommentTaskCopyWithImpl<ErrorCommentTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorCommentTask&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'SubmitTaskState.errorCommentTask(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorCommentTaskCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $ErrorCommentTaskCopyWith(ErrorCommentTask value, $Res Function(ErrorCommentTask) _then) = _$ErrorCommentTaskCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorCommentTaskCopyWithImpl<$Res>
    implements $ErrorCommentTaskCopyWith<$Res> {
  _$ErrorCommentTaskCopyWithImpl(this._self, this._then);

  final ErrorCommentTask _self;
  final $Res Function(ErrorCommentTask) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorCommentTask(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class UpdateTaskSuccess implements SubmitTaskState {
  const UpdateTaskSuccess(this.response);
  

 final  CreateTaskResponseModel response;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UpdateTaskSuccessCopyWith<UpdateTaskSuccess> get copyWith => _$UpdateTaskSuccessCopyWithImpl<UpdateTaskSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateTaskSuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode {
    return Object.hash(runtimeType,response);
}

@override
String toString() {
    return 'SubmitTaskState.updateTaskSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class $UpdateTaskSuccessCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $UpdateTaskSuccessCopyWith(UpdateTaskSuccess value, $Res Function(UpdateTaskSuccess) _then) = _$UpdateTaskSuccessCopyWithImpl;
@useResult
$Res call({
 CreateTaskResponseModel response
});




}
/// @nodoc
class _$UpdateTaskSuccessCopyWithImpl<$Res>
    implements $UpdateTaskSuccessCopyWith<$Res> {
  _$UpdateTaskSuccessCopyWithImpl(this._self, this._then);

  final UpdateTaskSuccess _self;
  final $Res Function(UpdateTaskSuccess) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(UpdateTaskSuccess(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateTaskResponseModel,
  ));
}


}

/// @nodoc


class LoadingDeleteTask implements SubmitTaskState {
  const LoadingDeleteTask();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingDeleteTask);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'SubmitTaskState.loadingDeleteTask()';
}


}




/// @nodoc


class DeleteTaskSuccess implements SubmitTaskState {
  const DeleteTaskSuccess(this.message);
  

 final  String message;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeleteTaskSuccessCopyWith<DeleteTaskSuccess> get copyWith => _$DeleteTaskSuccessCopyWithImpl<DeleteTaskSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DeleteTaskSuccess&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'SubmitTaskState.deleteTaskSuccess(message: $message)';
}


}

/// @nodoc
abstract mixin class $DeleteTaskSuccessCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $DeleteTaskSuccessCopyWith(DeleteTaskSuccess value, $Res Function(DeleteTaskSuccess) _then) = _$DeleteTaskSuccessCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$DeleteTaskSuccessCopyWithImpl<$Res>
    implements $DeleteTaskSuccessCopyWith<$Res> {
  _$DeleteTaskSuccessCopyWithImpl(this._self, this._then);

  final DeleteTaskSuccess _self;
  final $Res Function(DeleteTaskSuccess) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(DeleteTaskSuccess(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class ErrorDeleteTask implements SubmitTaskState {
  const ErrorDeleteTask(this.message);
  

 final  String message;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorDeleteTaskCopyWith<ErrorDeleteTask> get copyWith => _$ErrorDeleteTaskCopyWithImpl<ErrorDeleteTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorDeleteTask&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'SubmitTaskState.errorDeleteTask(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorDeleteTaskCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $ErrorDeleteTaskCopyWith(ErrorDeleteTask value, $Res Function(ErrorDeleteTask) _then) = _$ErrorDeleteTaskCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorDeleteTaskCopyWithImpl<$Res>
    implements $ErrorDeleteTaskCopyWith<$Res> {
  _$ErrorDeleteTaskCopyWithImpl(this._self, this._then);

  final ErrorDeleteTask _self;
  final $Res Function(ErrorDeleteTask) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorDeleteTask(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

/// @nodoc


class CreateReminderSuccess implements SubmitTaskState {
  const CreateReminderSuccess(this.response);
  

 final  CreateReminderResponseModel response;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreateReminderSuccessCopyWith<CreateReminderSuccess> get copyWith => _$CreateReminderSuccessCopyWithImpl<CreateReminderSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is CreateReminderSuccess&&(identical(other.response, response) || other.response == response));
}


@override
int get hashCode {
    return Object.hash(runtimeType,response);
}

@override
String toString() {
    return 'SubmitTaskState.createReminderSuccess(response: $response)';
}


}

/// @nodoc
abstract mixin class $CreateReminderSuccessCopyWith<$Res> implements $SubmitTaskStateCopyWith<$Res> {
  factory $CreateReminderSuccessCopyWith(CreateReminderSuccess value, $Res Function(CreateReminderSuccess) _then) = _$CreateReminderSuccessCopyWithImpl;
@useResult
$Res call({
 CreateReminderResponseModel response
});




}
/// @nodoc
class _$CreateReminderSuccessCopyWithImpl<$Res>
    implements $CreateReminderSuccessCopyWith<$Res> {
  _$CreateReminderSuccessCopyWithImpl(this._self, this._then);

  final CreateReminderSuccess _self;
  final $Res Function(CreateReminderSuccess) _then;

/// Create a copy of SubmitTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? response = null,}) {
  return _then(CreateReminderSuccess(
null == response ? _self.response : response // ignore: cast_nullable_to_non_nullable
as CreateReminderResponseModel,
  ));
}


}

// dart format on
