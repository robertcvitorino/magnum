import 'package:injectable/injectable.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/features/auth/domain/repository/auth_repository.dart';
import 'package:result_dart/result_dart.dart';

abstract class ILoginUseCase {
  AsyncResult<dynamic> call({required UserEntity user});
}

@LazySingleton(as: ILoginUseCase)
class LoginUseCase implements ILoginUseCase {
  final IAuthRepository repository;

  LoginUseCase({required this.repository});
  @override
  AsyncResult<dynamic> call({required UserEntity user}) async{
    return await repository.login(user: user);   
  }
}




