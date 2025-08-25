import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:result_dart/result_dart.dart';
import 'package:magnum_app/features/auth/data/repository/auth_repository_impl.dart';
import 'package:magnum_app/features/auth/data/datasource/auth_datasource.dart';
import 'package:magnum_app/core/shared/storage_preferences.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/core/erros/exception.dart';
import 'package:magnum_app/features/profile/data/profile_datasource.dart';

class MockAuthDatasource extends Mock implements IAuthDatasource {}

class MockFlutterStorage extends Mock implements IFlutterStorage {}

class MockProfileDatasource extends Mock implements IProfileDatasource {}

class MockUserCredential extends Mock implements UserCredential {}


class MockUser extends Mock implements User {}

void main() {
  late AuthRepositoryImpl repository;
  late MockAuthDatasource mockDatasource;
  late MockFlutterStorage mockLocalStorage;
  late MockProfileDatasource mockProfileDatasource;

  late MockUserCredential mockUserCredential;
  late MockUser mockUser;

  setUp(() {
    mockDatasource = MockAuthDatasource();
    mockLocalStorage = MockFlutterStorage();
    mockProfileDatasource = MockProfileDatasource();

    repository = AuthRepositoryImpl(

      datasource: mockDatasource,
      localStorage: mockLocalStorage,
      profileDatasource: mockProfileDatasource,
    );

    mockUserCredential = MockUserCredential();
    mockUser = MockUser();

    when(() => mockUser.email).thenReturn('test@email.com');
    when(() => mockUser.displayName).thenReturn('Teste');
    when(() => mockUser.photoURL).thenReturn('url');
    when(() => mockUser.uid).thenReturn('uuid123');

    when(() => mockUserCredential.user).thenReturn(mockUser);
  });

  final tUserEntity = UserEntity(
    email: 'test@email.com',
    password: 'password',
    name: 'Test User',
    age: '30',
    tastes: 'flutter',
  );

  group('login', () {
    test(
      'deve retornar Success(true) e salvar os dados do usuário quando o login for bem-sucedido',
      () async {       
        when(
          () => mockDatasource.login(
            email: tUserEntity.email!,
            password: tUserEntity.password!,
          ),
        ).thenAnswer((_) async => mockUserCredential);

        when(
          () => mockLocalStorage.write(
            key: any(named: 'key'),
            value: any(named: 'value'),
          ),
        ).thenAnswer((_) async {});

        final result = await repository.login(user: tUserEntity);

        expect(result.isSuccess(), true);
      },
    );

    test(
      'deve retornar Failure quando o datasource lançar ServerFailure no cadastro',
      () async {
        final serverFailure = ServerFailure(message: 'E-mail já existe');
        when(
          () => mockDatasource.singUp(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(serverFailure);

        final result = await repository.singUp(user: tUserEntity);

        expect(result, isA<Failure>());
        result.fold(
          (success) => fail('Deveria ter sido Failure'),
          (failure) => expect(failure, isA<ServerFailure>()),
        );
      },
    );
  });

  group('singUp', () {   
    test(
      'deve retornar Failure quando o datasource lançar ServerFailure no cadastro',
      () async {
        final serverFailure = ServerFailure(message: 'E-mail já existe');
        when(
          () => mockDatasource.singUp(
            email: any(named: 'email'),
            password: any(named: 'password'),
          ),
        ).thenThrow(serverFailure);

        final result = await repository.singUp(user: tUserEntity);

        expect(result, isA<Failure>());

        verifyNever(
          () => mockProfileDatasource.createUserProfile(
            uid: 'uuid',
            user: tUserEntity,
          ),
        );
      },
    );
  });

  group('logout', () {
    test(
      'deve retornar Success(true) quando o logout for bem-sucedido',
      () async {
        when(() => mockDatasource.logout()).thenAnswer((_) async {});

        final result = await repository.logout();

        expect(result, isA<Success>());
        verify(() => mockDatasource.logout()).called(1);
      },
    );

    test(
      'deve retornar Failure quando o datasource lançar uma exceção no logout',
      () async {
        final serverFailure = ServerFailure(message: 'Erro ao deslogar');
        when(() => mockDatasource.logout()).thenThrow(serverFailure);

        final result = await repository.logout();

        expect(result, isA<Failure>());
      },
    );
  });
}
