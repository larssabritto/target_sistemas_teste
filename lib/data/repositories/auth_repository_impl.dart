import 'package:firebase_auth/firebase_auth.dart';
import 'package:prova_conceito_target_sistemas/domain/enum/login_result_enum.dart';
import 'package:prova_conceito_target_sistemas/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._firebaseAuth);

  final FirebaseAuth _firebaseAuth;

  @override
  Future<LoginResult> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      return LoginResult.success;
    } on FirebaseAuthException catch (error) {
      switch (error.code) {
        case 'user-not-found':
          return LoginResult.userNotFound;
        case 'wrong-password':
          return LoginResult.wrongPassword;
        case 'invalid-credential':
          return LoginResult.invalidCredential;
        case 'too-many-requests':
          return LoginResult.tooManyRequests;
        case 'network-request-failed':
          return LoginResult.networkError;
        default:
          return LoginResult.authFailed;
      }
    } on Object {
      return LoginResult.authFailed;
    }
  }
}
