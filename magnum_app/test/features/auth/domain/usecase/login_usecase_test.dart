

import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_app/features/auth/domain/usecase/login_usecase.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

import 'package:magnum_app/features/auth/domain/repository/auth_repository.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/core/erros/exception.dart';

class MockAuthRepository extends Mock implements IAuthRepository {}

void main() {
  late LoginUseCase usecase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    usecase = LoginUseCase(repository: mockRepository);
  });

  final userEntity = UserEntity(
    email: 'test@email.com',
    password: 'password',
  );
  test(
    'deve retornar Success quando o repositório fizer o login com sucesso',
    () async {
      when(
        () => mockRepository.login(user: userEntity),
      ).thenAnswer((_) async => Success(true));
      final result = await usecase.call(user: userEntity);

      expect(result, isA<Success>());

      verify(() => mockRepository.login(user: userEntity)).called(1);
      verifyNoMoreInteractions(mockRepository);
    },
  );

  test(
    'deve retornar Failure quando o repositório falhar ao fazer o login',
    () async {
      final tFailure = ServerFailure(message: 'Credenciais inválidas');
      when(
        () => mockRepository.login(user: userEntity),
      ).thenAnswer((_) async => Failure(tFailure));
      final result = await usecase.call(user: userEntity);

      expect(result, isA<Failure>());

      result.fold(
        (success) => fail('O teste deveria falhar, mas obteve sucesso.'),
        (failure) => expect(failure, equals(tFailure)),
      );

      verify(() => mockRepository.login(user: userEntity)).called(1);
      verifyNoMoreInteractions(mockRepository);
    },
  );
}
