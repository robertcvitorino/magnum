import 'package:injectable/injectable.dart';
import 'package:magnum_app/core/erros/exception.dart';
import 'package:magnum_app/core/shared/storage_preferences.dart';
import 'package:magnum_app/features/auth/data/datasource/auth_datasource.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/features/auth/domain/repository/auth_repository.dart';
import 'package:magnum_app/features/profile/data/profile_datasource.dart';
import 'package:result_dart/result_dart.dart';

@LazySingleton(as: IAuthRepository)
class AuthRepositoryImpl implements IAuthRepository {
  final IAuthDatasource datasource;
  final IProfileDatasource profileDatasource;
  final IFlutterStorage localStorage;

  AuthRepositoryImpl({
    required this.datasource,
    required this.localStorage,
    required this.profileDatasource,
  });
  @override
  AsyncResult login({required UserEntity user}) async {
    try {
      final result = await datasource.login(
        email: user.email!,
        password: user.password!,
      );
      final uid = result.user?.uid;
      if (uid == null) {
        throw Failure(
          ServerFailure(message: 'Não foi possível obter o UID do usuário.'),
        );
      }
      final userCredential = await profileDatasource.getUserProfile(uid: uid);

      final userModel = UserEntity(
        email: userCredential.email,
        name: userCredential.name,
        age: userCredential.age,
        tastes: userCredential.tastes,
        imageUrl: userCredential.imageUrl ?? 'assets/img/avatar.png',
        postCount: userCredential.postCount,
        id: uid,
      );
      _saveUser(userModel);
      return Success(true);
    } on ServerFailure catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(ErroNotFound(message: e));
    }
  }

  @override
  AsyncResult singUp({required UserEntity user}) async {
    try {
      final credential = await datasource.singUp(
        email: user.email!,
        password: user.password!,
      );
      final uid = credential.user?.uid;
      if (uid == null) {
        throw Failure(
          ServerFailure(message: 'Não foi possível obter o UID do usuário.'),
        );
      }

      final userModel = UserEntity(
        email: user.email,
        name: user.name,
        age: user.age,
        tastes: user.tastes,
        imageUrl: user.imageUrl ?? 'assets/img/avatar.png',
        postCount: '0',
        id: uid,
      );
      _saveUser(userModel);

      await profileDatasource.createUserProfile(uid: uid, user: userModel);

      return Success(true);
    } on ServerFailure catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(ErroNotFound(message: e));
    }
  }

  @override
  AsyncResult<void> logout() async {
    try {
      await datasource.logout();
      await localStorage.deleteAll();
      return Success(true);
    } on ServerFailure catch (e) {
      return Failure(e);
    } catch (e) {
      return Failure(ErroNotFound(message: e));
    }
  }

  _saveUser(UserEntity user) async {
    await localStorage.write(key: 'user.email', value: user.email!);
    await localStorage.write(key: 'user.uid', value: user.id!);
    await localStorage.write(key: 'user.displayName', value: user.name!);
    await localStorage.write(key: 'user.photoUrl', value: user.imageUrl!);
    await localStorage.write(key: 'user.age', value: user.age!);
    await localStorage.write(key: 'user.tastes', value: user.tastes!);
  }
}
