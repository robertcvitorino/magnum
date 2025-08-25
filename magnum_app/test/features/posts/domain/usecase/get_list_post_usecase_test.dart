import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';
import 'package:magnum_app/features/posts/domain/repository/post_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

import 'package:magnum_app/features/posts/domain/usecase/get_list_post_usecase.dart';
import 'package:magnum_app/core/erros/exception.dart';

class MockPostRepository extends Mock implements IPostRepository {}

void main() {
  late GetPostsUseCase usecase;
  late MockPostRepository mockRepository;

  setUp(() {
    mockRepository = MockPostRepository();
    usecase = GetPostsUseCase(mockRepository);
  });

  const tPage = 1;
  final tPostEntityList = [
    PostEntity(id: '1', userId: '1', title: 'Test Title', body: 'Test Body'),
  ];
  final tFailure = ServerFailure(message: 'Não foi possível buscar os posts');

  test(
    'deve retornar Success com uma lista de PostEntity quando o repositório for bem-sucedido',
    () async {
      when(
        () => mockRepository.getListPost(page: any(named: 'page')),
      ).thenAnswer((_) async => Success(tPostEntityList));

      final result = await usecase.call(page: tPage);

      expect(result.getOrNull(), equals(tPostEntityList));

      verify(() => mockRepository.getListPost(page: tPage)).called(1);

      verifyNoMoreInteractions(mockRepository);
    },
  );

  test('deve retornar Failure quando o repositório falhar', () async {
    when(
      () => mockRepository.getListPost(page: any(named: 'page')),
    ).thenAnswer((_) async => Failure(tFailure));

    final result = await usecase.call(page: tPage);

    expect(result.exceptionOrNull(), equals(tFailure));

    verify(() => mockRepository.getListPost(page: tPage)).called(1);
    verifyNoMoreInteractions(mockRepository);
  });
}
