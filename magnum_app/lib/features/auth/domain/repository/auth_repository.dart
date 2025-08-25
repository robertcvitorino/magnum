
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:result_dart/result_dart.dart';

abstract class IAuthRepository {
  AsyncResult<dynamic> login({required UserEntity user});
  AsyncResult<dynamic> singUp({required UserEntity user});
  AsyncResult<void>  logout();
}