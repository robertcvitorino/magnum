

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:result_dart/result_dart.dart';

import 'package:magnum_app/features/posts/presentation/bloc/post_bloc.dart';
import 'package:magnum_app/features/posts/presentation/event/post_event.dart';
import 'package:magnum_app/features/posts/presentation/state/post_state.dart';
import 'package:magnum_app/features/posts/domain/usecase/get_list_post_usecase.dart';
import 'package:magnum_app/features/posts/domain/usecase/get_author_post_usecase.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';
import 'package:magnum_app/features/posts/domain/entities/author_entity.dart';
import 'package:magnum_app/core/erros/exception.dart'; 
class MockGetPostsUseCase extends Mock implements IGetPostsUseCase {}
class MockGetAuthorPostUseCase extends Mock implements IGetAuthorPostUseCase {}

void main() {
  late PostBloc postBloc;
  late MockGetPostsUseCase mockGetListPostUseCase;
  late MockGetAuthorPostUseCase mockGetAuthorPostUseCase;

  setUp(() {
    mockGetListPostUseCase = MockGetPostsUseCase();
    mockGetAuthorPostUseCase = MockGetAuthorPostUseCase();
    postBloc = PostBloc(
      getListPostUseCase: mockGetListPostUseCase,
      getAuthorPostUseCase: mockGetAuthorPostUseCase,
    );
  });

  tearDown(() {
    postBloc.close();
  });
  
  final tPostList = [PostEntity(id: '1', userId: '1', title: 'Test Title', body: 'Test Body')];
  final tAuthor = AuthorEntity(id: 1, name: 'John Doe', username: '', email: '');
  final tFailure = ServerFailure(message: 'Erro no servidor');
  const tPage = 1;

  test('o estado inicial deve ser PostStartState', () {
    expect(postBloc.state, isA<PostStartState>());
  });

  group('GetPostEvent', () {
    blocTest<PostBloc, PostState>(
      'deve emitir [PostListSucessState] quando o use case retornar sucesso',
      setUp: () {
        when(() => mockGetListPostUseCase.call(page: any(named: 'page')))
            .thenAnswer((_) async => Success(tPostList));
      },
      build: () => postBloc,
      act: (bloc) => bloc.add( GetPostEvent(page: tPage)),
      expect: () => <PostState>[
        PostListSucessState(list: tPostList),
      ],
      verify: (_) {
        verify(() => mockGetListPostUseCase.call(page: tPage)).called(1);
      },
    );

    blocTest<PostBloc, PostState>(
      'deve emitir [PostErrorState] quando o use case retornar falha',
      setUp: () {
        when(() => mockGetListPostUseCase.call(page: any(named: 'page')))
            .thenAnswer((_) async => Failure(tFailure));
      },
      build: () => postBloc,
      act: (bloc) => bloc.add( GetPostEvent(page: tPage)),
      expect: () => <PostState>[
        PostErrorState(exception: tFailure as ExceptionHandler),
      ],
    );
  });

  group('GetPostDetailsEvent', () {
    blocTest<PostBloc, PostState>(
      'deve emitir [PostLoadingState, PostAuthorSucessState] quando o use case retornar sucesso',
      setUp: () {
        when(() => mockGetAuthorPostUseCase.call(userId: any(named: 'userId')))
            .thenAnswer((_) async => Success(tAuthor));
      },
      build: () => postBloc,
      act: (bloc) => bloc.add( GetPostDetailsEvent(userId: '1')),
      expect: () => <PostState>[
        PostLoadingState(),
        PostAuthorSucessState(author: tAuthor),
      ],
      verify: (_) {
        verify(() => mockGetAuthorPostUseCase.call(userId: '1')).called(1);
      },
    );

    blocTest<PostBloc, PostState>(
      'deve emitir [PostLoadingState, PostErrorState] quando o use case retornar falha',
      setUp: () {
        when(() => mockGetAuthorPostUseCase.call(userId: any(named: 'userId')))
            .thenAnswer((_) async => Failure(tFailure));
      },
      build: () => postBloc,
      act: (bloc) => bloc.add( GetPostDetailsEvent(userId: '1')),
      expect: () => <PostState>[
        PostLoadingState(),
        PostErrorState(exception: tFailure as ExceptionHandler),
      ],
    );
  });
}