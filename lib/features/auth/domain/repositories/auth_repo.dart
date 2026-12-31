import 'package:cartly/core/errors/failures.dart';
import 'package:cartly/features/auth/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepo {
  Future<Either<Failure, UserEntity>> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<Either<Failure, UserEntity>> signUpWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
  });

  Future<Either<Failure, Unit>> sendPasswordResetEmail({required String email});

  Future<Either<Failure, Unit>> signOut();

  Either<Failure, UserEntity?> getCurrentUser();

  Stream<UserEntity?> get authStateChanges;
  String? getCachedUserName();
}
