import 'package:cartly/core/errors/failures.dart';
import 'package:cartly/features/auth/domain/entities/user_entity.dart';
import 'package:cartly/features/auth/domain/repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';

class GetCurrentUserAuthUseCase {
  const GetCurrentUserAuthUseCase(this._repo);

  final AuthRepo _repo;

  Either<Failure, UserEntity?> call() {
    return _repo.getCurrentUser();
  }

  Stream<UserEntity?> get authStateChanges => _repo.authStateChanges;
}
