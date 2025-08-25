import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:magnum_app/core/erros/exception.dart';
import 'package:magnum_app/core/network/end_point.dart';

abstract interface class IPostDatasource {
  Future<dynamic> getListPost({int page = 0});
  Future<dynamic> getAuthor({required String userId});
}

@LazySingleton(as: IPostDatasource)
class PostDatasourceImpl implements IPostDatasource {
  final Dio dio;
  PostDatasourceImpl({required this.dio});

  @override
  Future<dynamic> getListPost({int page = 0}) async {
    try {
      final response = await dio.get(
        Endpoints.post,
        queryParameters: {'_page': page, '_limit': 10},
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else if (response.statusCode! > 499) {
        throw const ServerFailure(message: "Ocorreu erro no servidor .");
      }
    } catch (e) {
      throw ServerFailure(message: e.toString());
    }
  }

  @override
  Future getAuthor({required String userId}) async {
    try {
      final response = await dio.get(
        Endpoints.user(userId),
        options: Options(
          headers: {
            "Content-Type": "application/json",
            "Accept": "application/json",
          },
        ),
      );
      if (response.statusCode == 200) {
        return response.data;
      } else if (response.statusCode! > 499) {
        throw const ServerFailure(message: "Ocorreu erro no servidor .");
      }
    } catch (e) {
      throw ServerFailure(message: e.toString());
    }
  }
}
