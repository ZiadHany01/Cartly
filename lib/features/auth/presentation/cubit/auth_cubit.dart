import 'dart:async';

import 'package:cartly/features/auth/domain/entities/user_entity.dart';
import 'package:cartly/features/auth/domain/repositories/auth_repo.dart';
import 'package:cartly/features/auth/domain/usecases/sign_out_auth_usecase.dart';
import 'package:cartly/features/auth/presentation/cubit/auth_state.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required AuthRepo authRepo, required this._signOutUseCase})
    : _authRepo = authRepo,
      super(const AuthUnknown()) {
    _subscription = authRepo.authStateChanges.listen(_onUserChanged);
  }
  final AuthRepo _authRepo;
  final SignOutAuthUseCase _signOutUseCase;
  late final StreamSubscription<UserEntity?> _subscription;

  void _onUserChanged(UserEntity? user) {
    if (user != null) {
      final cachedName = _authRepo.getCachedUserName();
      emit(AuthAuthenticated(user: user, cachedName: cachedName));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> signOut() async {
    final result = await _signOutUseCase();
    result.fold(
      (failure) => debugPrint('Sign out failed: ${failure.message}'),
      (_) {},
    );
  }

  @override
  Future<void> close() async {
    await _subscription.cancel();
    return super.close();
  }
}
