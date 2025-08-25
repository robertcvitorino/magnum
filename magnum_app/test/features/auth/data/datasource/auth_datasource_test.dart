
import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_app/features/auth/data/datasource/auth_datasource.dart';
import 'package:mocktail/mocktail.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:magnum_app/core/erros/exception.dart';

class MockFirebaseAuth extends Mock implements FirebaseAuth {}

class MockUserCredential extends Mock implements UserCredential {}

void main() {
  late AuthDatasource datasource;
  late MockFirebaseAuth mockFirebaseAuth;
  late MockUserCredential mockUserCredential;

  setUp(() {
    mockFirebaseAuth = MockFirebaseAuth();
    mockUserCredential = MockUserCredential();
    datasource = AuthDatasource(firebaseAuth: mockFirebaseAuth);
  });

  const email = 'test@email.com';
  const password = 'senha123';

  group('login', () {
    test(
      'deve retornar UserCredential quando o login for bem-sucedido',
      () async {
        when(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => mockUserCredential);
        final result = await datasource.login(
          email: email,
          password: password,
        );
        expect(result, equals(mockUserCredential));
        verify(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: email,
            password: password,
          ),
        ).called(1);
      },
    );

    test(
      'deve lançar ServerFailure quando o login falhar com FirebaseAuthException',
      () async {
        when(
          () => mockFirebaseAuth.signInWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(FirebaseAuthException(code: 'user-not-found'));

        final call = datasource.login;

        expect(
          () => call(email: email, password: password),
          throwsA(isA<ServerFailure>()),
        );
      },
    );
  });

  group('singUp', () {
    test(
      'deve retornar UserCredential quando o cadastro for bem-sucedido',
      () async {
        when(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenAnswer((_) async => mockUserCredential);

        final result = await datasource.singUp(
          email: email,
          password: password,
        );

        expect(result, equals(mockUserCredential));
      },
    );

    test('deve lançar ServerFailure com mensagem de senha fraca', () async {
      when(
        () => mockFirebaseAuth.createUserWithEmailAndPassword(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      ).thenThrow(FirebaseAuthException(code: 'weak-password'));

      final call = datasource.singUp;

      expect(
        () => call(email: email, password: password),
        throwsA(
          predicate(
            (e) =>
                e is ServerFailure &&
                e.message == 'A senha fornecida é muito fraca.',
          ),
        ),
      );
    });

    test(
      'deve lançar ServerFailure com mensagem de e-mail já em uso',
      () async {
        when(
          () => mockFirebaseAuth.createUserWithEmailAndPassword(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(FirebaseAuthException(code: 'email-already-in-use'));
        final call = datasource.singUp;
        expect(
          () => call(email: email, password: password),
          throwsA(
            predicate(
              (e) =>
                  e is ServerFailure &&
                  e.message == 'Já existe uma conta para este e-mail.',
            ),
          ),
        );
      },
    );
  });

  group('logout', () {
    test('deve chamar _firebaseAuth.signOut com sucesso', () async {
      when(() => mockFirebaseAuth.signOut()).thenAnswer((_) async => {});
      await datasource.logout();

      verify(() => mockFirebaseAuth.signOut()).called(1);
    });
  });
}
