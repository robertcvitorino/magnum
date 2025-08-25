
import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_app/features/auth/domain/usecase/singup_usecase.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

import 'package:magnum_app/features/auth/domain/repository/auth_repository.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/core/erros/exception.dart';

class MockAuthRepository extends Mock implements IAuthRepository {}

void main() {
  late SingUpUseCase usecase;
  late MockAuthRepository mockRepository;

  setUp(() {
    mockRepository = MockAuthRepository();
    usecase = SingUpUseCase(repository: mockRepository);
  });

  final userEntity = UserEntity(email: 'newuser@example.com', password: 'newpassword123');
  
  test('deve chamar repository.singUp e retornar Success quando o cadastro for bem-sucedido', () async {
    when(() => mockRepository.singUp(user: userEntity))
        .thenAnswer((_) async => const Success(true));

    final result= await usecase.call(user: userEntity);

    expect(result, isA<Success>());
    verify(() => mockRepository.singUp(user: userEntity));    
  });

  test('deve chamar repository.singUp e retornar Failure quando o cadastro falhar', () async {
    final tFailure = ServerFailure(message: 'E-mail já está em uso');
    
    when(() => mockRepository.singUp(user: userEntity))
        .thenAnswer((_) async => Failure(tFailure));

    final result = await usecase.call(user: userEntity);

    expect(result, isA<Failure>());
    
    result.fold(
      (success) => fail('O teste deveria retornar Failure, mas obteve Success.'), 
      (failure) => expect(failure, equals(tFailure)),
    );
    
    verify(() => mockRepository.singUp(user: userEntity));
  });
}