
import 'package:injectable/injectable.dart';
import 'package:magnum_app/features/posts/domain/repository/post_repository.dart';
import 'package:result_dart/result_dart.dart';
import '../entities/post_entity.dart';

abstract class IGetPostsUseCase {
  AsyncResult<List<PostEntity>  > call({required int page});
}

@LazySingleton(as: IGetPostsUseCase)
class GetPostsUseCase implements IGetPostsUseCase {
  final IPostRepository _repository;

  GetPostsUseCase(this._repository);
  @override
  AsyncResult<List<PostEntity>> call({required int page}) async {
    return await _repository.getListPost(page: page);
  }
}