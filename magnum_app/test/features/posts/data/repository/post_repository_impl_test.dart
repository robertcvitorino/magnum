import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:result_dart/result_dart.dart';

import 'package:magnum_app/features/posts/data/repository/post_repository_impl.dart';
import 'package:magnum_app/features/posts/data/datasource/post_datasource.dart';
import 'package:magnum_app/core/erros/exception.dart';

class MockPostDatasource extends Mock implements IPostDatasource {}

void main() {
  late PostRepositoryImpl repository;
  late MockPostDatasource mockDatasource;

  setUp(() {
    mockDatasource = MockPostDatasource();
    repository = PostRepositoryImpl(datasource: mockDatasource);
  });

  const page = 1;
  const userId = '1';

  final tRawPostList = [
    {'userId': 1, 'id': 1, 'title': 'Test Title 1', 'body': 'Test Body 1'},
  ];
  final tRawAuthor = {
    'id': 1,
    'name': 'Leanne Graham',
    'username': 'Bret',
    'email': 'Sincere@april.biz',
  };

  final tServerFailure = ServerFailure(message: 'Erro no servidor');
  final tGenericException = Exception('Algo deu errado');

  group('getListPost', () {
    test(
      'deve retornar Success com uma lista de PostEntity quando o datasource for bem-sucedido',
      () async {
        when(
          () => mockDatasource.getListPost(page: any(named: 'page')),
        ).thenAnswer((_) async => tRawPostList);

        final result = await repository.getListPost(page: page);

        expect(result.isSuccess(), true);

        verify(() => mockDatasource.getListPost(page: page));
      },
    );

    test(
      'deve retornar Failure com ServerFailure quando o datasource lançar ServerFailure',
      () async {
        when(
          () => mockDatasource.getListPost(page: any(named: 'page')),
        ).thenThrow(tServerFailure);

        final result = await repository.getListPost(page: page);

        expect(result, isA<Failure>());
        expect(result.exceptionOrNull(), equals(tServerFailure));
      },
    );

    test(
      'deve retornar Failure com ErroNotFound quando o datasource lançar uma exceção genérica',
      () async {
        when(
          () => mockDatasource.getListPost(page: any(named: 'page')),
        ).thenThrow(tGenericException);

        final result = await repository.getListPost(page: page);

        expect(result.exceptionOrNull(), isA<ErroNotFound>());
      },
    );
  });

  group('getAuthor', () {
    test(
      'deve retornar Success com um AuthorEntity quando o datasource for bem-sucedido',
      () async {
        when(
          () => mockDatasource.getAuthor(userId: '1'),
        ).thenAnswer((_) async => tRawAuthor);

        final result = await repository.getAuthor(userId: userId);

        expect(result.isSuccess(), true);
      },
    );

    test(
      'deve retornar Failure com ServerFailure quando o datasource lançar ServerFailure',
      () async {
        when(
          () => mockDatasource.getAuthor(userId: any(named: 'userId')),
        ).thenThrow(tServerFailure);

        final result = await repository.getAuthor(userId: userId);

        expect(result.exceptionOrNull(), equals(tServerFailure));
      },
    );

    test(
      'deve retornar Failure com ErroNotFound quando o datasource lançar uma exceção genérica',
      () async {
        when(
          () => mockDatasource.getAuthor(userId: any(named: 'userId')),
        ).thenThrow(tGenericException);

        final result = await repository.getAuthor(userId: userId);

        expect(result.exceptionOrNull(), isA<ErroNotFound>());
      },
    );
  });
}
