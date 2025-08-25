import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:magnum_app/features/auth/presentation/page/login_page.dart';
import 'package:magnum_app/features/auth/presentation/page/signup_page.dart';
import 'package:magnum_app/features/auth/presentation/page/splash_screen_page.dart';
import 'package:magnum_app/features/auth/presentation/page/welcome_page.dart';
import 'package:magnum_app/features/home/presentation/home_page.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';
import 'package:magnum_app/features/posts/presentation/page/post_details_page.dart';
import 'package:magnum_app/features/posts/presentation/page/post_page.dart';
import 'package:magnum_app/features/profile/presentation/page/profile_page.dart';

@singleton
class AppRouter {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String login = '/login';
  static const String signUpPage = '/sign-up';
  static const String home = '/';
  static const String profile = '/profile';
  static const String success = '/success';
  static const String details = '/details';

  late final GoRouter router = GoRouter(
    initialLocation: splash,
    routes: <RouteBase>[
      GoRoute(
        name: splash,
        path: splash,
        builder: (BuildContext context, GoRouterState state) {
          return const SplashScreenPage();
        },
      ),
      GoRoute(
        name: welcome,
        path: welcome,
        builder: (BuildContext context, GoRouterState state) {
          return const WelcomePage();
        },
      ),      
       GoRoute(
        name: login, 
        path: login,           
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: LoginPage(),
            transitionDuration: const Duration(milliseconds: 250),            
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: CurveTween(curve: Curves.easeIn).animate(animation),
                child: child,
              );
            },
          );
        },
      ),

       GoRoute(
        name: signUpPage, 
        path: signUpPage,           
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: SignUpPage(),
            transitionDuration: const Duration(milliseconds: 250),            
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: CurveTween(curve: Curves.easeIn).animate(animation),
                child: child,
              );
            },
          );
        },
      ),
      GoRoute(
        name: details, 
        path: details,           
        pageBuilder: (BuildContext context, GoRouterState state) {
          return CustomTransitionPage(
            key: state.pageKey,
            child: PostDetailsPage(post: state.extra as PostEntity),
            transitionDuration: const Duration(milliseconds: 250),            
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(
                opacity: CurveTween(curve: Curves.easeIn).animate(animation),
                child: child,
              );
            },
          );
        },
      ),
      
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return HomePage(child: navigationShell);
        },
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                name: home,
                path: home,                
                builder: (context, state) => const PostsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                name: profile,
                path: profile,
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],

    errorBuilder:
        (context, state) => Scaffold(
          body: Center(child: Text('Página não encontrada: ${state.error}')),
        ),
  );
}
