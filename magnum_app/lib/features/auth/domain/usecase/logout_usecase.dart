import 'package:injectable/injectable.dart';
import 'package:magnum_app/core/shared/storage_preferences.dart';
import 'package:magnum_app/features/auth/domain/repository/auth_repository.dart';
import 'package:result_dart/result_dart.dart';

abstract class ILogoutUseCase {
  AsyncResult<void> call();
}

@LazySingleton(as: ILogoutUseCase)
class LogoutUseCase implements ILogoutUseCase {
   final IFlutterStorage secureStorage;
  final IAuthRepository repository;

  LogoutUseCase({required this.repository, required this.secureStorage});
  @override
  AsyncResult<dynamic> call() async {
    await secureStorage.deleteAll();
    return await repository.logout();
  }
}
