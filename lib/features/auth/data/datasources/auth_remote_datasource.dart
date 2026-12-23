import 'package:cartly/core/errors/exceptions.dart';
import 'package:cartly/features/auth/data/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract interface class AuthRemoteDataSource {
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<UserModel> signUpWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
  });

  Future<void> sendPasswordResetEmail({required String email});

  Future<void> signOut();

  UserModel? getCurrentUser();

  Stream<UserModel?> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  @override
  Future<UserModel> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final user = credential.user;
      if (user == null) {
        throw const AuthException(
          message: 'Unable to retrieve user session after sign-in.',
          code: 'null-user',
        );
      }
      return UserModel.fromFirebaseUser(user);
    } on FirebaseAuthException catch (exception) {
      _throwMappedFirebaseException(exception);
    }
  }

  @override
  Future<UserModel> signUpWithEmailAndPassword({
    required String fullName,
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final createdUser = credential.user;
      if (createdUser == null) {
        throw const AuthException(
          message: 'Unable to create your account right now.',
          code: 'null-user',
        );
      }

      final trimmedName = fullName.trim();
      if (trimmedName.isNotEmpty) {
        await createdUser.updateDisplayName(trimmedName);
        await createdUser.reload();
      }

      final refreshedUser = _firebaseAuth.currentUser ?? createdUser;
      return UserModel.fromFirebaseUser(refreshedUser);
    } on FirebaseAuthException catch (exception) {
      _throwMappedFirebaseException(exception);
    }
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on FirebaseAuthException catch (exception) {
      _throwMappedFirebaseException(exception);
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _firebaseAuth.signOut();
    } on FirebaseAuthException catch (exception) {
      _throwMappedFirebaseException(exception);
    }
  }

  @override
  UserModel? getCurrentUser() {
    final user = _firebaseAuth.currentUser;
    return user == null ? null : UserModel.fromFirebaseUser(user);
  }

  @override
  Stream<UserModel?> get authStateChanges {
    return _firebaseAuth.userChanges().map(
      (user) => user == null ? null : UserModel.fromFirebaseUser(user),
    );
  }

  Never _throwMappedFirebaseException(FirebaseAuthException exception) {
    if (exception.code == 'network-request-failed') {
      throw const NetworkException();
    }

    final friendlyMessage = switch (exception.code) {
      'invalid-email' => 'Please enter a valid email address.',
      'user-disabled' =>
        'This account has been disabled. Please contact support.',
      'user-not-found' ||
      'wrong-password' ||
      'invalid-credential' => 'Incorrect email or password. Please try again.',
      'email-already-in-use' =>
        'An account already exists with this email address.',
      'weak-password' =>
        'Password is too weak. Please choose a stronger password.',
      'too-many-requests' =>
        'Too many attempts. Please wait a moment and try again.',
      'operation-not-allowed' =>
        'Email and password authentication is not enabled.',
      _ => exception.message ?? 'Authentication failed. Please try again.',
    };

    throw AuthException(message: friendlyMessage, code: exception.code);
  }
}
