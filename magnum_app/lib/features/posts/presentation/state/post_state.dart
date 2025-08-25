import 'package:equatable/equatable.dart';
import 'package:magnum_app/features/posts/domain/entities/author_entity.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';

sealed class PostState extends Equatable {
  const PostState();

  @override
  List<Object?> get props => [];
}

class PostStartState extends PostState {}

class PostLoadingState extends PostState {}

class PostListSucessState extends PostState {
  final List<PostEntity> list;
  const PostListSucessState({required this.list});
  @override
  List<Object?> get props => [list];
}

class PostAuthorSucessState extends PostState {
  final AuthorEntity author;
  const PostAuthorSucessState({required this.author});
  @override
  List<Object?> get props => [author];
}

class PostErrorState extends PostState {
  final Exception exception;

  const PostErrorState({required this.exception});
  @override
  List<Object?> get props => [exception];
}
