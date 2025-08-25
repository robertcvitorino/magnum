import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:magnum_app/app/router/app_router.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/core/shared/storage_preferences.dart';
import 'package:magnum_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:magnum_app/features/auth/presentation/event/auth_event.dart';
import 'package:magnum_app/features/auth/presentation/states/auth_state.dart';
import 'package:magnum_app/features/profile/presentation/components/profile_card.dart';
import 'package:magnum_app/features/profile/presentation/components/profile_header.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final IFlutterStorage secureStorage;
  late final AuthBloc authBloc;
  String email = '';
  String name = '';
  @override
  void initState() {
    super.initState();
    secureStorage = GetIt.I.get<IFlutterStorage>();
    authBloc = GetIt.I.get<AuthBloc>();
    getEmail();
  }

  getEmail() async {
    final String? emailLocal = await secureStorage.read(key: 'user.email');
    final String? nameLocal = await secureStorage.read(key: 'user.displayName');
    if (emailLocal != null && nameLocal != null) {
      setState(() {
        email = emailLocal;
        name = nameLocal;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      
      body: BlocProvider(
        create: (context) => authBloc,
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if(state is LogoutSucessState){
              context.go(AppRouter.welcome);
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                ProfileHeader(name: name, email: email),
                const SizedBox(height: 32),

                ProfileActionCard(
                  icon: Icon(
                    Icons.exit_to_app_rounded,
                    color: AppColors.primary,
                  ),
                  text: 'Sair do Aplicativo',
                  onTap: () {
                    authBloc.add(LogoutEvent());
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
