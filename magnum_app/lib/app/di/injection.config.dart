// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:cloud_firestore/cloud_firestore.dart' as _i974;
import 'package:dio/dio.dart' as _i361;
import 'package:firebase_auth/firebase_auth.dart' as _i59;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../core/shared/storage_preferences.dart' as _i254;
import '../../features/auth/data/datasource/auth_datasource.dart' as _i43;
import '../../features/auth/data/repository/auth_repository_impl.dart' as _i409;
import '../../features/auth/domain/repository/auth_repository.dart' as _i961;
import '../../features/auth/domain/usecase/login_usecase.dart' as _i911;
import '../../features/auth/domain/usecase/logout_usecase.dart' as _i757;
import '../../features/auth/domain/usecase/singup_usecase.dart' as _i756;
import '../../features/auth/presentation/bloc/auth_bloc.dart' as _i797;
import '../../features/posts/data/datasource/post_datasource.dart' as _i163;
import '../../features/posts/data/repository/post_repository_impl.dart'
    as _i930;
import '../../features/posts/domain/repository/post_repository.dart' as _i920;
import '../../features/posts/domain/usecase/get_author_post_usecase.dart'
    as _i214;
import '../../features/posts/domain/usecase/get_list_post_usecase.dart'
    as _i970;
import '../../features/posts/presentation/bloc/post_bloc.dart' as _i26;
import '../../features/profile/data/profile_datasource.dart' as _i56;
import '../router/app_router.dart' as _i81;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.singleton<_i81.AppRouter>(() => _i81.AppRouter());
    gh.lazySingleton<_i558.FlutterSecureStorage>(
      () => registerModule.flutterSecureStorage,
    );
    gh.lazySingleton<_i59.FirebaseAuth>(() => registerModule.firebaseAuth);
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.lazySingleton<_i974.FirebaseFirestore>(() => registerModule.firestore);
    gh.lazySingleton<_i254.StoragePreferences>(
      () => _i254.StoragePreferences(
        flutterStorage: gh<_i558.FlutterSecureStorage>(),
      ),
    );
    gh.lazySingleton<_i163.IPostDatasource>(
      () => _i163.PostDatasourceImpl(dio: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i254.IFlutterStorage>(
      () => registerModule.bindSecureStorage(gh<_i558.FlutterSecureStorage>()),
    );
    gh.lazySingleton<_i56.IProfileDatasource>(
      () =>
          _i56.ProfileDatasourceImpl(firestore: gh<_i974.FirebaseFirestore>()),
    );
    gh.lazySingleton<_i920.IPostRepository>(
      () => _i930.PostRepositoryImpl(datasource: gh<_i163.IPostDatasource>()),
    );
    gh.lazySingleton<_i43.IAuthDatasource>(
      () => _i43.AuthDatasource(firebaseAuth: gh<_i59.FirebaseAuth>()),
    );
    gh.lazySingleton<_i961.IAuthRepository>(
      () => _i409.AuthRepositoryImpl(
        datasource: gh<_i43.IAuthDatasource>(),
        localStorage: gh<_i254.IFlutterStorage>(),
        profileDatasource: gh<_i56.IProfileDatasource>(),
      ),
    );
    gh.lazySingleton<_i970.IGetPostsUseCase>(
      () => _i970.GetPostsUseCase(gh<_i920.IPostRepository>()),
    );
    gh.lazySingleton<_i214.IGetAuthorPostUseCase>(
      () => _i214.GetAuthorPostUseCase(gh<_i920.IPostRepository>()),
    );
    gh.lazySingleton<_i757.ILogoutUseCase>(
      () => _i757.LogoutUseCase(
        repository: gh<_i961.IAuthRepository>(),
        secureStorage: gh<_i254.IFlutterStorage>(),
      ),
    );
    gh.lazySingleton<_i756.ISingUpUseCase>(
      () => _i756.SingUpUseCase(repository: gh<_i961.IAuthRepository>()),
    );
    gh.lazySingleton<_i911.ILoginUseCase>(
      () => _i911.LoginUseCase(repository: gh<_i961.IAuthRepository>()),
    );
    gh.factory<_i797.AuthBloc>(
      () => _i797.AuthBloc(
        loginUseCase: gh<_i911.ILoginUseCase>(),
        singUpUseCase: gh<_i756.ISingUpUseCase>(),
        logoutUseCase: gh<_i757.ILogoutUseCase>(),
      ),
    );
    gh.factory<_i26.PostBloc>(
      () => _i26.PostBloc(
        getListPostUseCase: gh<_i970.IGetPostsUseCase>(),
        getAuthorPostUseCase: gh<_i214.IGetAuthorPostUseCase>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
