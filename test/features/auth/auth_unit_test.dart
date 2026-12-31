import 'package:cartly/core/config/cache_helper.dart';
import 'package:cartly/core/errors/exceptions.dart';
import 'package:cartly/core/errors/failures.dart';
import 'package:cartly/core/utils/auth_validators.dart';
import 'package:cartly/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:cartly/features/auth/data/models/user_model.dart';
import 'package:cartly/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:cartly/features/auth/domain/entities/user_entity.dart';
import 'package:cartly/features/auth/domain/usecases/login_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/reset_password_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/sign_out_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/sign_up_auth_usecase.dart';
import 'package:cartly/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/auth_state.dart';
import 'package:cartly/features/auth/presentation/cubit/login_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/login_state.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_state.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeAuthRemoteDataSource implements AuthRemoteDataSource {
  UserModel? currentUser;
  Object? errorToThrow;

  @override
  Stream<UserModel?> get authStateChanges => Stream.value(currentUser);

  @override
  UserModel? getCurrentUser() {
    _maybeThrow();
    return currentUser;
  }

  @override
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    _maybeThrow();
    final user = UserModel(
      uid: 'uid-123',
      email: email.trim(),
      displayName: 'Cartly User',
      emailVerified: true,
    );
    currentUser = user;
    return user;
  }

  @override
  Future<UserModel> signUpWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
  }) async {
    _maybeThrow();
    final user = UserModel(
      uid: 'uid-456',
      email: email.trim(),
      displayName: fullName.trim(),
    );
    currentUser = user;
    return user;
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    _maybeThrow();
  }

  @override
  Future<void> signOut() async {
    _maybeThrow();
    currentUser = null;
  }

  void _maybeThrow() {
    final error = errorToThrow;
    if (error is AuthException) {
      throw error;
    }
    if (error is NetworkException) {
      throw error;
    }
  }
}

// add _FakeCacheHelper
class _FakeCacheHelper implements CacheHelper {
  final Map<String, dynamic> _storage = {};
  Future<void> clear() async {
    _storage.clear();
  }

  Future<bool> containsKey(String key) async {
    return _storage.containsKey(key);
  }

  Future<void> remove(String key) async {
    _storage.remove(key);
  }

  Future<void> setBool(String key, bool value) async {
    _storage[key] = value;
  }

  Future<void> setString(String key, String value) async {
    _storage[key] = value;
  }

  Future<bool?> getBool(String key) async {
    return _storage[key] as bool?;
  }

  Future<String?> getString(String key) async {
    return _storage[key] as String?;
  }

  @override
  String? getUserName() {
    throw UnimplementedError();
  }

  @override
  Future<bool> removeUserName() {
    throw UnimplementedError();
  }

  @override
  Future<bool> setUserName(String name) {
    throw UnimplementedError();
  }
}

void main() {
  group('UserEntity & UserModel', () {
    test('UserEntity supports value equality and copyWith', () {
      const first = UserEntity(
        uid: 'u1',
        email: 'a@b.com',
        displayName: 'Zeyad',
      );
      const second = UserEntity(
        uid: 'u1',
        email: 'a@b.com',
        displayName: 'Zeyad',
      );

      expect(first, equals(second));
      expect(first.copyWith(emailVerified: true).emailVerified, isTrue);
    });

    test('UserModel serializes toJson and deserializes fromJson', () {
      const model = UserModel(
        uid: 'u1',
        email: 'user@cartly.app',
        displayName: 'Zeyad',
        photoUrl: 'https://example.com/p.png',
        emailVerified: true,
      );

      final json = model.toJson();
      final restored = UserModel.fromJson(json);

      expect(restored, equals(model));
    });
  });

  group('AuthRepoImpl & Cubits', () {
    late _FakeAuthRemoteDataSource dataSource;
    late AuthRepoImpl repo;
    late CacheHelper cacheHelper;

    setUp(() {
      dataSource = _FakeAuthRemoteDataSource();
      cacheHelper = _FakeCacheHelper();
      repo = AuthRepoImpl(dataSource, cacheHelper: cacheHelper);
    });

    test('AuthRepoImpl maps AuthException to AuthFailure', () async {
      dataSource.errorToThrow = const AuthException(
        message: 'Incorrect email or password. Please try again.',
        code: 'invalid-credential',
      );

      final result = await repo.loginWithEmailAndPassword(
        email: 'a@b.com',
        password: 'wrong',
      );

      expect(
        result,
        equals(
          const Left<Failure, UserEntity>(
            AuthFailure(
              message: 'Incorrect email or password. Please try again.',
              code: 'invalid-credential',
            ),
          ),
        ),
      );
    });

    test('AuthRepoImpl maps NetworkException to NetworkFailure', () async {
      dataSource.errorToThrow = const NetworkException();

      final result = await repo.loginWithEmailAndPassword(
        email: 'a@b.com',
        password: 'secret',
      );

      expect(result.isLeft(), isTrue);
      result.fold(
        (failure) => expect(failure, isA<NetworkFailure>()),
        (_) => fail('Expected Left(NetworkFailure)'),
      );
    });

    test('SignUpCubit emits SignUpLoading then SignUpSuccess', () async {
      final cubit = SignUpCubit(signUpUseCase: SignUpAuthUseCase(repo));
      final states = <SignUpState>[];
      final subscription = cubit.stream.listen(states.add);

      await cubit.signUp(
        fullName: 'Zeyad',
        email: 'zeyad@cartly.app',
        password: 'Password1!',
      );
      await Future<void>.delayed(Duration.zero);

      expect(states, [const SignUpLoading(), const SignUpSuccess()]);

      await subscription.cancel();
      await cubit.close();
    });

    test('LoginCubit emits LoginLoading then LoginError on failure', () async {
      dataSource.errorToThrow = const AuthException(message: 'Wrong password');
      final cubit = LoginCubit(
        loginUseCase: LoginUseCase(repo),
        resetPasswordUseCase: ResetPasswordAuthUseCase(repo),
      );
      final states = <LoginState>[];
      final subscription = cubit.stream.listen(states.add);

      await cubit.login(email: 'a@b.com', password: 'wrong');
      await Future<void>.delayed(Duration.zero);

      expect(states, [
        const LoginLoading(),
        const LoginError(message: 'Wrong password'),
      ]);

      await subscription.cancel();
      await cubit.close();
    });

    test('AuthCubit follows authStateChanges and cancels on close', () async {
      dataSource.currentUser = const UserModel(
        uid: 'u1',
        email: 'a@b.com',
        displayName: 'Zeyad',
      );
      final cubit = AuthCubit(
        authRepo: repo,
        signOutUseCase: SignOutAuthUseCase(repo),
      );
      expect(cubit.state, const AuthUnknown());

      await Future<void>.delayed(Duration.zero);
      expect(cubit.state, isA<AuthAuthenticated>());

      await cubit.close();
    });

    test('AuthCubit emits AuthUnauthenticated when no user', () async {
      final cubit = AuthCubit(
        authRepo: repo,
        signOutUseCase: SignOutAuthUseCase(repo),
      );

      await Future<void>.delayed(Duration.zero);
      expect(cubit.state, const AuthUnauthenticated());

      await cubit.close();
    });
  });

  group('AuthValidators', () {
    test('enforces sign-up password rules', () {
      expect(AuthValidators.validateSignUpPassword('short'), isNotNull);
      expect(
        AuthValidators.validateSignUpPassword('alllowercase1!'),
        isNotNull,
      );
      expect(AuthValidators.validateSignUpPassword('NoNumberHere!'), isNotNull);
      expect(AuthValidators.validateSignUpPassword('NoSpecial123'), isNotNull);
      expect(AuthValidators.validateSignUpPassword('StrongPass1!'), isNull);
    });
  });
}
