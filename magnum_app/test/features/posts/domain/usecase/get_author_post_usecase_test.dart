import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

import 'package:magnum_app/features/posts/domain/usecase/get_author_post_usecase.dart';
import 'package:magnum_app/features/posts/domain/repository/post_repository.dart';
import 'package:magnum_app/features/posts/domain/entities/author_entity.dart';
import 'package:magnum_app/core/erros/exception.dart'; 
class MockPostRepository extends Mock implements IPostRepository {}

void main() {
  late GetAuthorPostUseCase usecase;
  late MockPostRepository mockRepository;

  setUp(() {
    mockRepository = MockPostRepository();
    usecase = GetAuthorPostUseCase(mockRepository);
  });

  const tUserId = '1';
  final tAuthorEntity = AuthorEntity(id: 1, name: 'John Doe', username: '', email: '');
  final tFailure = ServerFailure(message: 'Autor não encontrado');
  
  test('deve retornar Success com uma AuthorEntity quando o repositório for bem-sucedido', () async {
    when(() => mockRepository.getAuthor(userId: any(named: 'userId')))
        .thenAnswer((_) async => Success(tAuthorEntity));

    final result = await usecase.call(userId: tUserId);

    expect(result.getOrNull(), equals(tAuthorEntity));
    
    verify(() => mockRepository.getAuthor(userId: tUserId)).called(1);
    
    verifyNoMoreInteractions(mockRepository);
  });

  test('deve retornar Failure quando o repositório falhar', () async {
    when(() => mockRepository.getAuthor(userId: any(named: 'userId')))
        .thenAnswer((_) async => Failure(tFailure));

    final result = await usecase.call(userId: tUserId);

    expect(result.exceptionOrNull(), equals(tFailure));
    
    verify(() => mockRepository.getAuthor(userId: tUserId)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}