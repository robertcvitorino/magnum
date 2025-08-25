import 'package:magnum_app/features/posts/domain/entities/author_entity.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';
import 'package:result_dart/result_dart.dart';

abstract interface class IPostRepository {
  AsyncResult<List<PostEntity>> getListPost({required int page});
  AsyncResult<AuthorEntity> getAuthor({required String userId});
}
