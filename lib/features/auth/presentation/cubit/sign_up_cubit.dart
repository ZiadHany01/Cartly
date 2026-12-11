import 'package:cartly/features/auth/domain/usecases/sign_up_auth_usecase.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit({required SignUpAuthUseCase signUpUseCase})
    : _signUpUseCase = signUpUseCase,
      super(const SignUpInitial());

  final SignUpAuthUseCase _signUpUseCase;

  Future<void> signUp({
    required String fullName,
    required String email,
    required String password,
  }) async {
    emit(const SignUpLoading());
    final result = await _signUpUseCase(
      SignUpParams(fullName: fullName, email: email, password: password),
    );
    result.fold(
      (failure) => emit(SignUpError(message: failure.message)),
      (_) => emit(const SignUpSuccess()),
    );
  }
}
