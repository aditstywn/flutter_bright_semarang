part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.started() = _Started;
  const factory AuthEvent.login(LoginRequestModel login) = _Login;
  const factory AuthEvent.register(RegisterRequestModel register) = _Register;
  const factory AuthEvent.resetPassword(String email) = _ResetPassword;
  const factory AuthEvent.changePassword(ChangePasswordRequestModel request) =
      _ChangePassword;
}
