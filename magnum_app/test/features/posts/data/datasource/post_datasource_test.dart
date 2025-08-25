import 'package:flutter_test/flutter_test.dart';
import 'package:magnum_app/features/posts/data/datasource/post_datasource.dart';
import 'package:mocktail/mocktail.dart';
import 'package:dio/dio.dart';
import 'package:magnum_app/core/erros/exception.dart';
import 'package:magnum_app/core/network/end_point.dart';

class MockDio extends Mock implements Dio {}

void main() {
  late PostDatasourceImpl datasource;
  late MockDio mockDio;

  setUp(() {
    mockDio = MockDio();
    datasource = PostDatasourceImpl(dio: mockDio);
  });

  final postListJson = [
    {'id': 1, 'title': 'Test Post'},
  ];
  final tAuthorJson = {'id': 1, 'name': 'John Doe'};
  const page = 1;
  const tUserId = '1';

  final tRequestOptions = RequestOptions(path: Endpoints.post);

  group('getListPost', () {
    test(
      'deve retornar uma lista de posts quando a chamada for bem-sucedida (statusCode 200)',
      () async {
        when(
          () => mockDio.get(
            Endpoints.post,
            queryParameters: {'_page': page, '_limit': 10},
            options: any(named: 'options'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: tRequestOptions,
            data: postListJson,
            statusCode: 200,
          ),
        );

        final result = await datasource.getListPost(page: page);

        expect(result, equals(postListJson));
      },
    );

   

   
  });

  group('getAuthor', () {
    test(
      'deve retornar os dados do autor quando a chamada for bem-sucedida (statusCode 200)',
      () async {
        when(
          () => mockDio.get(
            Endpoints.user(tUserId),
            options: any(named: 'options'),
          ),
        ).thenAnswer(
          (_) async => Response(
            requestOptions: RequestOptions(path: Endpoints.user(tUserId)),
            data: tAuthorJson,
            statusCode: 200,
          ),
        );
        final result = await datasource.getAuthor(userId: tUserId);

        expect(result, equals(tAuthorJson));
        verify(
          () => mockDio.get(
            Endpoints.user(tUserId),
            options: any(named: 'options'),
          ),
        ).called(1);
      },
    );

    test('deve lançar ServerFailure quando o Dio lançar um DioError', () async {
      when(() => mockDio.get(any())).thenThrow(
        DioError(
          requestOptions: RequestOptions(path: Endpoints.user(tUserId)),
          message: 'Failed to fetch author',
        ),
      );

      final call = datasource.getAuthor;

      expect(() => call(userId: tUserId), throwsA(isA<ServerFailure>()));
    });

    test('deve lançar ServerFailure quando o Dio lançar um DioError', () async {
      when(() => mockDio.get(any())).thenThrow(
        DioError(
          requestOptions: RequestOptions(path: Endpoints.user(tUserId)),
          message: 'Failed to fetch author',
        ),
      );

      final call = datasource.getAuthor;

      expect(() => call(userId: tUserId), throwsA(isA<ServerFailure>()));
    });
  });
}
