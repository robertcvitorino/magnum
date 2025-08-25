import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:magnum_app/features/auth/domain/usecase/login_usecase.dart';
import 'package:magnum_app/features/auth/domain/usecase/logout_usecase.dart';
import 'package:magnum_app/features/auth/domain/usecase/singup_usecase.dart';
import 'package:magnum_app/features/auth/presentation/event/auth_event.dart';
import 'package:magnum_app/features/auth/presentation/states/auth_state.dart';

@injectable
class AuthBloc extends Bloc<LoginEvent, AuthState> {
  final ILoginUseCase loginUseCase;
  final ISingUpUseCase singUpUseCase;
  final ILogoutUseCase logoutUseCase;

  AuthBloc({
    required this.loginUseCase,
    required this.singUpUseCase,
    required this.logoutUseCase,
  }) : super(AuthStartState()) {
    on<LoginWithEmailPasswordEvent>(_loginWithEmailAndPassword);
    on<SingUpEvent>(_singUp);
    on<LogoutEvent>(_logout);
  }
  _loginWithEmailAndPassword(event, Emitter<AuthState> emit) async {
    emit(LoadingState());
    final response = await loginUseCase(user: event.user);

    response.fold((success) async {
      emit(SucessState(message: success));
    }, (failure) => emit(ErrorState(exception: failure)));
  }

  _singUp(event, Emitter<AuthState> emit) async {
    emit(LoadingState());
    final response = await singUpUseCase(user: event.user);

    response.fold((success) async {
      emit(SucessState(message: success));
    }, (failure) => emit(ErrorState(exception: failure)));
  }

  _logout(event, Emitter<AuthState> emit) async {
    await logoutUseCase();

    emit(LogoutSucessState());
  }
}
