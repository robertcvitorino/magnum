
import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_app/features/auth/domain/usecase/logout_usecase.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';
import 'package:magnum_app/core/erros/exception.dart'; 
import 'package:magnum_app/core/shared/storage_preferences.dart'; 
import 'package:magnum_app/features/auth/domain/repository/auth_repository.dart';

class MockAuthRepository extends Mock implements IAuthRepository {}
class MockFlutterStorage extends Mock implements IFlutterStorage {}

void main() {
  late LogoutUseCase usecase;
  late MockAuthRepository mockRepository;
  late MockFlutterStorage mockSecureStorage;

  setUp(() {
    mockRepository = MockAuthRepository();
    mockSecureStorage = MockFlutterStorage();
    usecase = LogoutUseCase(
      repository: mockRepository,
      secureStorage: mockSecureStorage,
    );
  });

  group('LogoutUseCase', () {
    test('deve limpar o storage e retornar Success quando o logout do repositório for bem-sucedido', () async {
      when(() => mockSecureStorage.deleteAll()).thenAnswer((_) async {});
      when(() => mockRepository.logout()).thenAnswer((_) async => const Success(unit)); 

      final result = await usecase.call();

      expect(result, isA<Success>());
      
      verifyInOrder([
        () => mockSecureStorage.deleteAll(),
        () => mockRepository.logout(),
      ]);
      
      verifyNoMoreInteractions(mockRepository);
      verifyNoMoreInteractions(mockSecureStorage);
    });

    test('deve limpar o storage e retornar Failure quando o logout do repositório falhar', () async {
      final tFailure = ServerFailure(message: 'Erro no servidor ao deslogar');
      when(() => mockSecureStorage.deleteAll()).thenAnswer((_) async {});
      when(() => mockRepository.logout()).thenAnswer((_) async => Failure(tFailure));

      final result = await usecase.call();

      expect(result, isA<Failure>());
      result.fold(
        (_) => fail('Deveria ser Failure'),
        (failure) => expect(failure, equals(tFailure)),
      );

      verify(() => mockSecureStorage.deleteAll()).called(1);
      verify(() => mockRepository.logout()).called(1);
    });

    test('deve lançar uma exceção e não chamar o repositório se a limpeza do storage falhar', () async {
      final tException = Exception('Erro ao acessar o storage');
      when(() => mockSecureStorage.deleteAll()).thenThrow(tException);

      final call = usecase.call;

      expect(call, throwsA(equals(tException)));
      
      verifyNever(() => mockRepository.logout());
    });
  });
}