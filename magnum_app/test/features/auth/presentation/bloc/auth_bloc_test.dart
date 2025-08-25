import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:result_dart/result_dart.dart';
import 'package:magnum_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:magnum_app/features/auth/presentation/event/auth_event.dart';
import 'package:magnum_app/features/auth/presentation/states/auth_state.dart';
import 'package:magnum_app/features/auth/domain/usecase/login_usecase.dart';
import 'package:magnum_app/features/auth/domain/usecase/logout_usecase.dart';
import 'package:magnum_app/features/auth/domain/usecase/singup_usecase.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/core/erros/exception.dart';

class MockLoginUseCase extends Mock implements ILoginUseCase {}

class MockSingUpUseCase extends Mock implements ISingUpUseCase {}

class MockLogoutUseCase extends Mock implements ILogoutUseCase {}

void main() {
  late AuthBloc authBloc;
  late MockLoginUseCase mockLoginUseCase;
  late MockSingUpUseCase mockSingUpUseCase;
  late MockLogoutUseCase mockLogoutUseCase;

  setUp(() {
    mockLoginUseCase = MockLoginUseCase();
    mockSingUpUseCase = MockSingUpUseCase();
    mockLogoutUseCase = MockLogoutUseCase();
    authBloc = AuthBloc(
      loginUseCase: mockLoginUseCase,
      singUpUseCase: mockSingUpUseCase,
      logoutUseCase: mockLogoutUseCase,
    );
  });

  tearDown(() {
    authBloc.close();
  });

  final userEntity = UserEntity(
    email: 'test@example.com',
    password: 'password',
  );
  final tSuccessMessage = 'Login bem-sucedido';
  final tFailure = ServerFailure(message: 'Erro no servidor');

  test('o estado inicial deve ser AuthStartState', () {
    expect(authBloc.state, isA<AuthStartState>());
  });

  group('LoginWithEmailPasswordEvent', () {
    blocTest<AuthBloc, AuthState>(
      'deve emitir [LoadingState, SucessState] quando o login for bem-sucedido',
      setUp: () {
        when(
          () => mockLoginUseCase.call(user: userEntity),
        ).thenAnswer((_) async => Success(tSuccessMessage));
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(LoginWithEmailPasswordEvent(user: userEntity)),
      expect:
          () => <AuthState>[
            LoadingState(),
            SucessState(message: tSuccessMessage),
          ],
      verify: (_) {
        verify(() => mockLoginUseCase.call(user: userEntity));
      },
    );

    blocTest<AuthBloc, AuthState>(
      'deve emitir [LoadingState, ErrorState] quando o login falhar',
      setUp: () {
        when(
          () => mockLoginUseCase.call(user: userEntity),
        ).thenAnswer((_) async => Failure(tFailure));
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(LoginWithEmailPasswordEvent(user: userEntity)),
      expect:
          () => <AuthState>[LoadingState(), ErrorState(exception: tFailure)],
    );
  });

  group('SingUpEvent', () {
    blocTest<AuthBloc, AuthState>(
      'deve emitir [LoadingState, SucessState] quando o cadastro for bem-sucedido',
      setUp: () {
        when(
          () => mockSingUpUseCase.call(user: userEntity),
        ).thenAnswer((_) async => Success(tSuccessMessage));
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(SingUpEvent(user: userEntity)),
      expect:
          () => <AuthState>[
            LoadingState(),
            SucessState(message: tSuccessMessage),
          ],
    );

    blocTest<AuthBloc, AuthState>(
      'deve emitir [LoadingState, ErrorState] quando o cadastro falhar',
      setUp: () {
        when(
          () => mockSingUpUseCase.call(user: userEntity),
        ).thenAnswer((_) async => Failure(tFailure));
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(SingUpEvent(user: userEntity)),
      expect:
          () => <AuthState>[LoadingState(), ErrorState(exception: tFailure)],
    );
  });

  group('LogoutEvent', () {
    blocTest<AuthBloc, AuthState>(
      'deve emitir [LogoutSucessState] quando o logout for bem-sucedido',
      setUp: () {
        when(
          () => mockLogoutUseCase.call(),
        ).thenAnswer((_) async => const Success(unit));
      },
      build: () => authBloc,
      act: (bloc) => bloc.add(LogoutEvent()),
      expect: () => <AuthState>[LogoutSucessState()],
    );
  });
}
