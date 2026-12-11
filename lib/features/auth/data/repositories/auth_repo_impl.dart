import 'package:cartly/core/errors/exceptions.dart';
import 'package:cartly/core/errors/failures.dart';
import 'package:cartly/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:cartly/features/auth/domain/entities/user_entity.dart';
import 'package:cartly/features/auth/domain/repositories/auth_repo.dart';
import 'package:dartz/dartz.dart';

class AuthRepoImpl implements AuthRepo {
  const AuthRepoImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<Either<Failure, UserEntity>> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) => _execute(
    () => _remoteDataSource.loginWithEmailAndPassword(
      email: email,
      password: password,
    ),
  );

  @override
  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
  }) => _execute(
    () => _remoteDataSource.signUpWithEmailAndPassword(
      fullName: fullName,
      email: email,
      password: password,
    ),
  );

  @override
  Future<Either<Failure, Unit>> sendPasswordResetEmail({
    required String email,
  }) => _execute(() async {
    await _remoteDataSource.sendPasswordResetEmail(email: email);
    return unit;
  });

  @override
  Future<Either<Failure, Unit>> signOut() => _execute(() async {
    await _remoteDataSource.signOut();
    return unit;
  });

  @override
  Either<Failure, UserEntity?> getCurrentUser() {
    try {
      return Right(_remoteDataSource.getCurrentUser());
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }

  @override
  Stream<UserEntity?> get authStateChanges =>
      _remoteDataSource.authStateChanges;

  Future<Either<Failure, T>> _execute<T>(Future<T> Function() action) async {
    try {
      return Right(await action());
    } on NetworkException catch (exception) {
      return Left(NetworkFailure(message: exception.message));
    } on AuthException catch (exception) {
      return Left(
        AuthFailure(message: exception.message, code: exception.code),
      );
    } catch (_) {
      return const Left(UnexpectedFailure());
    }
  }
}
