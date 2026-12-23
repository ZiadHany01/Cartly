import 'package:cartly/core/errors/failures.dart';
import 'package:cartly/features/auth/domain/entities/user_entity.dart';
import 'package:cartly/features/auth/domain/repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

class SignUpParams extends Equatable {
  const SignUpParams({
    required this.fullName,
    required this.email,
    required this.password,
  });

  final String fullName;
  final String email;
  final String password;

  @override
  List<Object?> get props => [fullName, email, password];
}

class SignUpAuthUseCase {
  const SignUpAuthUseCase(this._repo);

  final AuthRepo _repo;

  Future<Either<Failure, UserEntity>> call(SignUpParams params) {
    return _repo.signUpWithEmailAndPassword(
      fullName: params.fullName,
      email: params.email,
      password: params.password,
    );
  }
}
