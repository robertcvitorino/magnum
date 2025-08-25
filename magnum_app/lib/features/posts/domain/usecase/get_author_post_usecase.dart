import 'package:injectable/injectable.dart';
import 'package:magnum_app/features/posts/domain/entities/author_entity.dart';
import 'package:magnum_app/features/posts/domain/repository/post_repository.dart';
import 'package:result_dart/result_dart.dart';

abstract class IGetAuthorPostUseCase {
  AsyncResult<AuthorEntity> call({required String userId});
}

@LazySingleton(as: IGetAuthorPostUseCase)
class GetAuthorPostUseCase implements IGetAuthorPostUseCase {
  final IPostRepository _repository;

  GetAuthorPostUseCase(this._repository);
  @override
  AsyncResult<AuthorEntity> call({required String userId}) async {
    return await _repository.getAuthor(userId: userId);
  }
}
