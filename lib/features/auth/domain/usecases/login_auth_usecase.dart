import 'package:cartly/core/errors/failures.dart';
import 'package:cartly/features/auth/domain/entities/user_entity.dart';
import 'package:cartly/features/auth/domain/repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class LoginParams extends Equatable {
  const LoginParams({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

class LoginUseCase {
  const LoginUseCase(this._repo);

  final AuthRepo _repo;

  Future<Either<Failure, UserEntity>> call(LoginParams params) {
    return _repo.loginWithEmailAndPassword(
      email: params.email,
      password: params.password,
    );
  }
}
