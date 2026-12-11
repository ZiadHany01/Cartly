import 'package:cartly/features/auth/domain/usecases/login_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/reset_password_auth_usecase.dart';
import 'package:cartly/features/auth/presentation/cubit/login_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({
    required LoginUseCase loginUseCase,
    required ResetPasswordAuthUseCase resetPasswordUseCase,
  }) : _loginUseCase = loginUseCase,
       _resetPasswordUseCase = resetPasswordUseCase,
       super(const LoginInitial());

  final LoginUseCase _loginUseCase;
  final ResetPasswordAuthUseCase _resetPasswordUseCase;

  Future<void> login({required String email, required String password}) async {
    emit(const LoginLoading());
    final result = await _loginUseCase(
      LoginParams(email: email, password: password),
    );
    result.fold(
      (failure) => emit(LoginError(message: failure.message)),
      (_) => emit(const LoginSuccess()),
    );
  }

  Future<void> sendPasswordReset({required String email}) async {
    emit(const LoginLoading());
    final result = await _resetPasswordUseCase(email);
    result.fold(
      (failure) => emit(LoginError(message: failure.message)),
      (_) => emit(LoginPasswordResetSent(email: email.trim())),
    );
  }
}
