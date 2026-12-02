// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'detail_task_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DetailTaskEvent {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTaskEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTaskEvent()';
}


}

/// @nodoc
class $DetailTaskEventCopyWith<$Res>  {
$DetailTaskEventCopyWith(DetailTaskEvent _, $Res Function(DetailTaskEvent) __);
}


/// Adds pattern-matching-related methods to [DetailTaskEvent].
extension DetailTaskEventPatterns on DetailTaskEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _Started value)?  started,TResult Function( _GetDetailTask value)?  getDetailTask,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _GetDetailTask() when getDetailTask != null:
return getDetailTask(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _Started value)  started,required TResult Function( _GetDetailTask value)  getDetailTask,}){
final _that = this;
switch (_that) {
case _Started():
return started(_that);case _GetDetailTask():
return getDetailTask(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _Started value)?  started,TResult? Function( _GetDetailTask value)?  getDetailTask,}){
final _that = this;
switch (_that) {
case _Started() when started != null:
return started(_that);case _GetDetailTask() when getDetailTask != null:
return getDetailTask(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  started,TResult Function( int id)?  getDetailTask,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _GetDetailTask() when getDetailTask != null:
return getDetailTask(_that.id);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  started,required TResult Function( int id)  getDetailTask,}) {final _that = this;
switch (_that) {
case _Started():
return started();case _GetDetailTask():
return getDetailTask(_that.id);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  started,TResult? Function( int id)?  getDetailTask,}) {final _that = this;
switch (_that) {
case _Started() when started != null:
return started();case _GetDetailTask() when getDetailTask != null:
return getDetailTask(_that.id);case _:
  return null;

}
}

}

/// @nodoc


class _Started implements DetailTaskEvent {
  const _Started();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Started);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTaskEvent.started()';
}


}




/// @nodoc


class _GetDetailTask implements DetailTaskEvent {
  const _GetDetailTask(this.id);
  

 final  int id;

/// Create a copy of DetailTaskEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GetDetailTaskCopyWith<_GetDetailTask> get copyWith => __$GetDetailTaskCopyWithImpl<_GetDetailTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GetDetailTask&&(identical(other.id, id) || other.id == id));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id);
}

@override
String toString() {
    return 'DetailTaskEvent.getDetailTask(id: $id)';
}


}

/// @nodoc
abstract mixin class _$GetDetailTaskCopyWith<$Res> implements $DetailTaskEventCopyWith<$Res> {
  factory _$GetDetailTaskCopyWith(_GetDetailTask value, $Res Function(_GetDetailTask) _then) = __$GetDetailTaskCopyWithImpl;
@useResult
$Res call({
 int id
});




}
/// @nodoc
class __$GetDetailTaskCopyWithImpl<$Res>
    implements _$GetDetailTaskCopyWith<$Res> {
  __$GetDetailTaskCopyWithImpl(this._self, this._then);

  final _GetDetailTask _self;
  final $Res Function(_GetDetailTask) _then;

/// Create a copy of DetailTaskEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? id = null,}) {
  return _then(_GetDetailTask(
null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc
mixin _$DetailTaskState {





@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTaskState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTaskState()';
}


}

/// @nodoc
class $DetailTaskStateCopyWith<$Res>  {
$DetailTaskStateCopyWith(DetailTaskState _, $Res Function(DetailTaskState) __);
}


/// Adds pattern-matching-related methods to [DetailTaskState].
extension DetailTaskStatePatterns on DetailTaskState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( Initial value)?  initial,TResult Function( LoadingDetailTask value)?  loadingDetailTask,TResult Function( DetailTaskSuccess value)?  detailTaskSuccess,TResult Function( ErrorDetailTask value)?  errorDetailTask,required TResult orElse(),}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingDetailTask() when loadingDetailTask != null:
return loadingDetailTask(_that);case DetailTaskSuccess() when detailTaskSuccess != null:
return detailTaskSuccess(_that);case ErrorDetailTask() when errorDetailTask != null:
return errorDetailTask(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( Initial value)  initial,required TResult Function( LoadingDetailTask value)  loadingDetailTask,required TResult Function( DetailTaskSuccess value)  detailTaskSuccess,required TResult Function( ErrorDetailTask value)  errorDetailTask,}){
final _that = this;
switch (_that) {
case Initial():
return initial(_that);case LoadingDetailTask():
return loadingDetailTask(_that);case DetailTaskSuccess():
return detailTaskSuccess(_that);case ErrorDetailTask():
return errorDetailTask(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( Initial value)?  initial,TResult? Function( LoadingDetailTask value)?  loadingDetailTask,TResult? Function( DetailTaskSuccess value)?  detailTaskSuccess,TResult? Function( ErrorDetailTask value)?  errorDetailTask,}){
final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial(_that);case LoadingDetailTask() when loadingDetailTask != null:
return loadingDetailTask(_that);case DetailTaskSuccess() when detailTaskSuccess != null:
return detailTaskSuccess(_that);case ErrorDetailTask() when errorDetailTask != null:
return errorDetailTask(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loadingDetailTask,TResult Function( DetailTaskResponseModel detailTask)?  detailTaskSuccess,TResult Function( String message)?  errorDetailTask,required TResult orElse(),}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingDetailTask() when loadingDetailTask != null:
return loadingDetailTask();case DetailTaskSuccess() when detailTaskSuccess != null:
return detailTaskSuccess(_that.detailTask);case ErrorDetailTask() when errorDetailTask != null:
return errorDetailTask(_that.message);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loadingDetailTask,required TResult Function( DetailTaskResponseModel detailTask)  detailTaskSuccess,required TResult Function( String message)  errorDetailTask,}) {final _that = this;
switch (_that) {
case Initial():
return initial();case LoadingDetailTask():
return loadingDetailTask();case DetailTaskSuccess():
return detailTaskSuccess(_that.detailTask);case ErrorDetailTask():
return errorDetailTask(_that.message);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loadingDetailTask,TResult? Function( DetailTaskResponseModel detailTask)?  detailTaskSuccess,TResult? Function( String message)?  errorDetailTask,}) {final _that = this;
switch (_that) {
case Initial() when initial != null:
return initial();case LoadingDetailTask() when loadingDetailTask != null:
return loadingDetailTask();case DetailTaskSuccess() when detailTaskSuccess != null:
return detailTaskSuccess(_that.detailTask);case ErrorDetailTask() when errorDetailTask != null:
return errorDetailTask(_that.message);case _:
  return null;

}
}

}

/// @nodoc


class Initial implements DetailTaskState {
  const Initial();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is Initial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTaskState.initial()';
}


}




/// @nodoc


class LoadingDetailTask implements DetailTaskState {
  const LoadingDetailTask();
  






@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is LoadingDetailTask);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
    return 'DetailTaskState.loadingDetailTask()';
}


}




/// @nodoc


class DetailTaskSuccess implements DetailTaskState {
  const DetailTaskSuccess(this.detailTask);
  

 final  DetailTaskResponseModel detailTask;

/// Create a copy of DetailTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DetailTaskSuccessCopyWith<DetailTaskSuccess> get copyWith => _$DetailTaskSuccessCopyWithImpl<DetailTaskSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is DetailTaskSuccess&&(identical(other.detailTask, detailTask) || other.detailTask == detailTask));
}


@override
int get hashCode {
    return Object.hash(runtimeType,detailTask);
}

@override
String toString() {
    return 'DetailTaskState.detailTaskSuccess(detailTask: $detailTask)';
}


}

/// @nodoc
abstract mixin class $DetailTaskSuccessCopyWith<$Res> implements $DetailTaskStateCopyWith<$Res> {
  factory $DetailTaskSuccessCopyWith(DetailTaskSuccess value, $Res Function(DetailTaskSuccess) _then) = _$DetailTaskSuccessCopyWithImpl;
@useResult
$Res call({
 DetailTaskResponseModel detailTask
});




}
/// @nodoc
class _$DetailTaskSuccessCopyWithImpl<$Res>
    implements $DetailTaskSuccessCopyWith<$Res> {
  _$DetailTaskSuccessCopyWithImpl(this._self, this._then);

  final DetailTaskSuccess _self;
  final $Res Function(DetailTaskSuccess) _then;

/// Create a copy of DetailTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? detailTask = null,}) {
  return _then(DetailTaskSuccess(
null == detailTask ? _self.detailTask : detailTask // ignore: cast_nullable_to_non_nullable
as DetailTaskResponseModel,
  ));
}


}

/// @nodoc


class ErrorDetailTask implements DetailTaskState {
  const ErrorDetailTask(this.message);
  

 final  String message;

/// Create a copy of DetailTaskState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ErrorDetailTaskCopyWith<ErrorDetailTask> get copyWith => _$ErrorDetailTaskCopyWithImpl<ErrorDetailTask>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is ErrorDetailTask&&(identical(other.message, message) || other.message == message));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message);
}

@override
String toString() {
    return 'DetailTaskState.errorDetailTask(message: $message)';
}


}

/// @nodoc
abstract mixin class $ErrorDetailTaskCopyWith<$Res> implements $DetailTaskStateCopyWith<$Res> {
  factory $ErrorDetailTaskCopyWith(ErrorDetailTask value, $Res Function(ErrorDetailTask) _then) = _$ErrorDetailTaskCopyWithImpl;
@useResult
$Res call({
 String message
});




}
/// @nodoc
class _$ErrorDetailTaskCopyWithImpl<$Res>
    implements $ErrorDetailTaskCopyWith<$Res> {
  _$ErrorDetailTaskCopyWithImpl(this._self, this._then);

  final ErrorDetailTask _self;
  final $Res Function(ErrorDetailTask) _then;

/// Create a copy of DetailTaskState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? message = null,}) {
  return _then(ErrorDetailTask(
null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
