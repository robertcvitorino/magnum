
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:magnum_app/app/router/app_router.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/app/theme/app_text_styles.dart';
import 'package:magnum_app/app/theme/components/custom_text_form_filed.dart';
import 'package:magnum_app/app/theme/components/primary_button.dart';
import 'package:magnum_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:magnum_app/features/auth/domain/entities/user.dart';
import 'package:magnum_app/features/auth/presentation/event/auth_event.dart';
import 'package:magnum_app/features/auth/presentation/states/auth_state.dart';
import 'package:validatorless/validatorless.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late AuthBloc bloc;
  bool obscureText = true;

  @override
  void initState() {
    super.initState();
    bloc = GetIt.I<AuthBloc>();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocProvider(
        create: (context) => bloc,
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is ErrorState) {
              var snackBar = SnackBar(
                content: Text(
                  state.exception.message,
                  style: AppTextStyles.subtitle2.copyWith(fontSize: 15),
                ),
                backgroundColor: AppColors.error,
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
            if (state is SucessState) {
              context.go(AppRouter.home);
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.close,color: AppColors.primary,),
                          onPressed: () {
                            context.pop();
                          },
                        ),
                         Center(child: Image.asset('assets/img/logo.png', height: 300)),
                        const SizedBox(height: 70),
                        Text(
                          'Entre na sua\nConta Magnum Bank',
                          style:AppTextStyles.headline3, 
                        ),
                        
                        const SizedBox(height: 50),
                        Text(
                          'Email',
                          style:AppTextStyles.subtitle1.copyWith(fontSize: 15)
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _emailController,
                          validator: Validatorless.multiple([
                            Validatorless.required('Email obrigatório'),
                            Validatorless.email('Email inválido'),
                          ])                              ,
                          keyboardType: TextInputType.emailAddress, labelText: '',
                          
                        ),                        
                        const SizedBox(height: 16),
                         Text('Senha',style:AppTextStyles.subtitle1.copyWith(fontSize: 15)),
                        const SizedBox(height: 6),
                        CustomTextFormField(
                          controller: _passwordController,
                          validator:
                              Validatorless.required('Senha obrigatório'),
                          obscureText: obscureText,
                          labelText: '',
                          suffix: GestureDetector(
                              onTap: () {
                                obscureText = !obscureText;
                                setState(() {});
                              },
                              child: Icon(
                                obscureText
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: AppColors.textTertiary,
                              ),
                            ),
                          
                        ), 
                        const SizedBox(height: 80),
                        BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            return state is LoadingState
                                ? Center(
                                    child: CircularProgressIndicator(
                                      color: AppColors.primary,
                                    ),
                                  )
                                : SizedBox(
                                    width: double.infinity,
                                    child: PrimaryButton(text: 'Entrar'.toUpperCase(), onPressed: () {
                                        final formValid =
                                            _formKey.currentState?.validate() ??
                                                false;
                                        if (formValid) {
                                          bloc.add(LoginWithEmailPasswordEvent(
                                           user: UserEntity(email: _emailController.text, password: _passwordController.text),
                                          ));
                                        } else {
                                          var snackBar = const SnackBar(
                                            content: Text(
                                                'Por favor, verifique os campos preenchidos.'),
                                            backgroundColor: Colors.red,
                                          );
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(snackBar);
                                        }
                                      },) 
                                  );
                          },
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Wrap(
                            children: [
                              Text('Você não tem uma conta Magnum Bank? ',
                                  style: TextStyle(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 15,
                                      color: AppColors.textSecondary,
                                      fontFamily:
                                          GoogleFonts.karla().fontFamily)),
                              GestureDetector(
                                onTap: () {
                                  context.go(AppRouter.signUpPage);
                                },
                                child:  Text(
                                  'Criar conta'.toUpperCase(),
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
