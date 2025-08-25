import 'package:firebase_auth/firebase_auth.dart';
import 'package:injectable/injectable.dart';
import 'package:magnum_app/core/erros/exception.dart';

abstract class IAuthDatasource {
  Future<UserCredential> login({
    required String email,
    required String password,
  });
  Future<UserCredential> singUp({
    required String email,
    required String password,
  });
  Future<void> logout();
}

@LazySingleton(as: IAuthDatasource)
class AuthDatasource implements IAuthDatasource {
  final FirebaseAuth _firebaseAuth;

  AuthDatasource({required FirebaseAuth firebaseAuth})
    : _firebaseAuth = firebaseAuth;
  @override
  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException {
      throw ServerFailure(message: 'Email ou senha incorretos.');
    }
  }

  @override
  Future<UserCredential> singUp({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return result;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        throw ServerFailure(message: 'A senha fornecida é muito fraca.');
      } else if (e.code == 'email-already-in-use') {
        throw ServerFailure(message: 'Já existe uma conta para este e-mail.');
      }
      throw ErroNotFound(message: 'Email ou senha já cadastrados.');
    }
  }

  @override
  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }
}
