import 'package:cartly/core/errors/failures.dart';
import 'package:cartly/features/auth/domain/repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';

class ResetPasswordAuthUseCase {
  const ResetPasswordAuthUseCase(this._repo);

  final AuthRepo _repo;

  Future<Either<Failure, Unit>> call(String email) {
    return _repo.sendPasswordResetEmail(email: email);
  }
}
