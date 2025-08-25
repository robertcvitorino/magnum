import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:magnum_app/core/erros/exception.dart';
import 'package:magnum_app/features/posts/domain/usecase/get_author_post_usecase.dart';
import 'package:magnum_app/features/posts/domain/usecase/get_list_post_usecase.dart';

import '../event/post_event.dart';
import '../state/post_state.dart';

@injectable
class PostBloc extends Bloc<PostEvent, PostState> {
  final IGetPostsUseCase getListPostUseCase;
  final IGetAuthorPostUseCase getAuthorPostUseCase;
  PostBloc({
    required this.getListPostUseCase,
    required this.getAuthorPostUseCase,
  }) : super(PostStartState()) {
    on<GetPostEvent>(_getPost);
    on<GetPostDetailsEvent>(_getPostDetails);
  }

  _getPost(event, Emitter<PostState> emit) async {
    final result = await getListPostUseCase(page: event.page);
    result.fold(
      (success) {
        emit(PostListSucessState(list: success));
      },
      (failure) => emit(PostErrorState(exception: failure as ExceptionHandler)),
    );
  }

  _getPostDetails(event, Emitter<PostState> emit) async {
    emit(PostLoadingState());
    final result = await getAuthorPostUseCase(userId: event.userId);
    result.fold(
      (success) {
        emit(PostAuthorSucessState(author: success));
      },
      (failure) => emit(PostErrorState(exception: failure as ExceptionHandler)),
    );
  }
}
