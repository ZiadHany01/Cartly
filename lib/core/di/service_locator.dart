import 'package:cartly/core/config/cache_helper.dart';
import 'package:cartly/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:cartly/features/auth/data/repositories/auth_repo_impl.dart';
import 'package:cartly/features/auth/domain/repositories/auth_repo.dart';
import 'package:cartly/features/auth/domain/usecases/get_current_user_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/login_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/reset_password_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/sign_out_auth_usecase.dart';
import 'package:cartly/features/auth/domain/usecases/sign_up_auth_usecase.dart';
import 'package:cartly/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/login_cubit.dart';
import 'package:cartly/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

final GetIt sl = GetIt.instance;

Future<void> setupServiceLocator(CacheHelper cacheHelper) async {
  if (!sl.isRegistered<FirebaseAuth>()) {
    sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  }

  if (!sl.isRegistered<AuthRemoteDataSource>()) {
    sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()),
    );
  }
  if (!sl.isRegistered<CacheHelper>()) {
    sl.registerSingleton<CacheHelper>(cacheHelper);
  }
  if (!sl.isRegistered<AuthRepo>()) {
    sl.registerLazySingleton<AuthRepo>(
      () => AuthRepoImpl(sl(), cacheHelper: sl()),
    );
  }

  if (!sl.isRegistered<LoginUseCase>()) {
    sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));
  }

  if (!sl.isRegistered<SignUpAuthUseCase>()) {
    sl.registerLazySingleton<SignUpAuthUseCase>(() => SignUpAuthUseCase(sl()));
  }

  if (!sl.isRegistered<ResetPasswordAuthUseCase>()) {
    sl.registerLazySingleton<ResetPasswordAuthUseCase>(
      () => ResetPasswordAuthUseCase(sl()),
    );
  }

  if (!sl.isRegistered<SignOutAuthUseCase>()) {
    sl.registerLazySingleton<SignOutAuthUseCase>(
      () => SignOutAuthUseCase(sl()),
    );
  }

  if (!sl.isRegistered<GetCurrentUserAuthUseCase>()) {
    sl.registerLazySingleton<GetCurrentUserAuthUseCase>(
      () => GetCurrentUserAuthUseCase(sl()),
    );
  }

  if (!sl.isRegistered<AuthCubit>()) {
    sl.registerFactory(() => AuthCubit(authRepo: sl(), signOutUseCase: sl()));
  }

  if (!sl.isRegistered<LoginCubit>()) {
    sl.registerFactory(
      () => LoginCubit(loginUseCase: sl(), resetPasswordUseCase: sl()),
    );
  }

  if (!sl.isRegistered<SignUpCubit>()) {
    sl.registerFactory(() => SignUpCubit(signUpUseCase: sl()));
  }
}
