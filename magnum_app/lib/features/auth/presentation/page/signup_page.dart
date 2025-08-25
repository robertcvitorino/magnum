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

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;
  late TextEditingController _nameController;
  late TextEditingController _ageController;
  late TextEditingController _tastesController;
  late AuthBloc bloc;
  bool obscureText = true;

  @override
  void initState() {
    super.initState();
    bloc = GetIt.I<AuthBloc>();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
    _nameController = TextEditingController();
    _ageController = TextEditingController();
    _tastesController = TextEditingController();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _emailController.dispose();
    _confirmPasswordController.dispose();
    _nameController.dispose();
    _ageController.dispose();
    _tastesController.dispose();
    super.dispose();
  }

  _clear() {
    _emailController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    _nameController.clear();
    _ageController.clear();
    _tastesController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocProvider(
        create: (context) => bloc,
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is SucessState) {
              _clear();
              var snackBar = SnackBar(
                content: Text(
                  "Conta criada com sucesso!",
                  style: AppTextStyles.subtitle2,
                ),
                backgroundColor: AppColors.primary,
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
            if (state is ErrorState) {
              var snackBar = SnackBar(
                content: Text(
                  state.exception.message,
                  style: TextStyle(
                    fontFamily: GoogleFonts.karla().fontFamily,
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                backgroundColor: AppColors.error,
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            }
          },
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  child: Form(
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.close,
                            color: AppColors.primary,
                          ),
                          onPressed: () {
                            context.pop();
                          },
                        ),
                        const SizedBox(height: 70),
                        Text('Criar conta', style: AppTextStyles.headline3),
                        const SizedBox(height: 8),
                        Text(
                          'Abra uma conta Magnum Bank preenchendo os campos abaixo.',
                          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Email',
                          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _emailController,
                          validator: Validatorless.multiple([
                            Validatorless.required('Email obrigatório'),
                            Validatorless.email('Email inválido'),
                          ]),
                          labelText: '',
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Senha',
                          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _passwordController,
                          validator: Validatorless.multiple([
                            Validatorless.required('Senha obrigatória'),
                          ]),
                          labelText: '',
                          obscureText: obscureText,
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
                              size: 20,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Confirmar senha',
                          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _confirmPasswordController,
                          validator: Validatorless.multiple([
                            Validatorless.required(
                              'Confirmar senha obrigatório',
                            ),
                            Validatorless.compare(
                              _passwordController,
                              'As senhas devem ser iguais',
                            ),
                          ]),
                          labelText: '',
                          obscureText: obscureText,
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
                              size: 20,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Nome completo',
                          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _nameController,
                          labelText: '',
                          validator: Validatorless.required(
                            'Campo Nome completo obrigatório',
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Idade',
                          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _ageController,
                          labelText: '',
                          keyboardType: TextInputType.number,
                          validator: Validatorless.required(
                            'Campo Idade obrigatório',
                          ),
                        ),
                        const SizedBox(height: 16),

                        Text(
                          'Gosto',
                          style: AppTextStyles.subtitle1.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 10),
                        CustomTextFormField(
                          controller: _tastesController,
                          labelText: '',
                          validator: Validatorless.required(
                            'Campo  Gosto obrigatório',
                          ),
                        ),

                        const SizedBox(height: 94),
                        BlocBuilder<AuthBloc, AuthState>(
                          builder: (context, state) {
                            return state is LoadingState
                                ? Center(
                                  child: CircularProgressIndicator(
                                    color: Color(0xFF1877F2),
                                  ),
                                )
                                : SizedBox(
                                  width: double.infinity,
                                  child: PrimaryButton(
                                    text: 'Criar conta'.toUpperCase(),
                                    onPressed: () {
                                      final formValid =
                                          _formKey.currentState?.validate() ??
                                          false;
                                      if (formValid) {
                                        bloc.add(
                                          SingUpEvent(
                                            user: UserEntity(
                                              email: _emailController.text,
                                              password:
                                                  _passwordController.text,
                                              name: _nameController.text,
                                              age: _ageController.text,
                                              tastes: _tastesController.text,
                                            ),
                                          ),
                                        );
                                      } else {
                                        var snackBar = const SnackBar(
                                          content: Text(
                                            'Preencha todos os campos',
                                          ),
                                          backgroundColor: AppColors.error,
                                        );
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(snackBar);
                                      }
                                    },
                                  ),
                                );
                          },
                        ),
                        const SizedBox(height: 16),
                        Center(
                          child: Wrap(
                            alignment: WrapAlignment.center,
                            children: [
                              Text(
                                "Você já tem uma conta Magnum Bank? ",
                                style: AppTextStyles.subtitle1.copyWith(
                                  fontSize: 15,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  context.go(AppRouter.login);
                                },
                                child: Text(
                                  "Faça login".toUpperCase(),
                                  style: AppTextStyles.headline3.copyWith(
                                    fontSize: 15,
                                    color: AppColors.primary,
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
