import 'package:injectable/injectable.dart';
import 'package:magnum_app/core/erros/exception.dart';
import 'package:magnum_app/features/posts/data/mapper/author_mapper.dart';
import 'package:magnum_app/features/posts/data/mapper/post_mapper.dart';
import 'package:magnum_app/features/posts/domain/entities/author_entity.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';
import 'package:magnum_app/features/posts/domain/repository/post_repository.dart';
import 'package:result_dart/result_dart.dart';

import '../datasource/post_datasource.dart';

@LazySingleton(as: IPostRepository)
class PostRepositoryImpl implements IPostRepository {
  final IPostDatasource datasource;

  PostRepositoryImpl({required this.datasource});
 @override
  AsyncResult<List<PostEntity>> getListPost({required int page }) async {
    try {
      final response = await datasource.getListPost(page: page);
      final List<PostEntity> data = (response as List).map<PostEntity>((element) => PostMapper.toEntity(element as Map<String, dynamic>)).toList();
       
      return Success(data);
    } on ServerFailure catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(ErroNotFound(message: e.toString()));
    }
  }

  @override
  AsyncResult<AuthorEntity> getAuthor({required String userId})async {
    try {
      final response = await datasource.getAuthor(userId: userId);
      final  data = AuthorMapper.toEntity(response );
       
      return Success(data);
    } on ServerFailure catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(ErroNotFound(message: e.toString()));
    }
  }
}
