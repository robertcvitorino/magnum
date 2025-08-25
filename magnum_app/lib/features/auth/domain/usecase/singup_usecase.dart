import 'package:injectable/injectable.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/features/auth/domain/repository/auth_repository.dart';
import 'package:result_dart/result_dart.dart';

abstract class ISingUpUseCase {
  AsyncResult<dynamic> call({required UserEntity user});
}

@LazySingleton(as: ISingUpUseCase)
class SingUpUseCase implements ISingUpUseCase {
  final IAuthRepository repository;

  SingUpUseCase({required this.repository});
  @override
  AsyncResult<dynamic> call({required UserEntity user}) async{
    return await repository.singUp(user: user);   
  }
}