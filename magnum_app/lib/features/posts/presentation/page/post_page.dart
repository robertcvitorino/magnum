import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:magnum_app/app/router/app_router.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/core/shared/storage_preferences.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';
import 'package:magnum_app/features/posts/presentation/bloc/post_bloc.dart';
import 'package:magnum_app/features/posts/presentation/components/post_card_component.dart';
import 'package:magnum_app/features/posts/presentation/event/post_event.dart';
import 'package:magnum_app/features/posts/presentation/state/post_state.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  var _page = 1;
  late final PostBloc postBloc;
  final List<PostEntity> listPost = [];
  late final ScrollController scrollController;
  ValueNotifier loanding = ValueNotifier(false);
  late final IFlutterStorage secureStorage;
  String name = '';

  @override
  void initState() {
    super.initState();
    scrollController = ScrollController();
    secureStorage = GetIt.I.get<IFlutterStorage>();
    postBloc = GetIt.I.get<PostBloc>();
    postBloc.add(GetPostEvent(page: 1));
    scrollController.addListener(() {
      infiniteScroll();
    });
    getEmail();
  }

    getEmail() async {
    final String? nameLocal = await secureStorage.read(key: 'user.displayName');
    if ( nameLocal != null) {
      setState(() {
        name = nameLocal;
      });
    }
  }

  infiniteScroll() {
    double maxScroll = scrollController.position.maxScrollExtent;
    double currentScroll = scrollController.position.pixels;
    final loandingCurrent = !loanding.value;
    if (currentScroll >= maxScroll && loandingCurrent) {
      loanding.value = true;
      postBloc.add(GetPostEvent(page: _page));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => postBloc,
      child: BlocConsumer<PostBloc, PostState>(
        listener: (context, state) {
          if (state is PostListSucessState) {
            listPost.addAll(state.list);
            loanding.value = false;
            _page = _page + 1;
          }
        },
        builder: (context, state) {
          if (state is PostStartState) {
            return Lottie.asset('assets/lottie/loading.json', height: 200);
          }

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20),
                        Text(
                          'Olá $name',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                            fontFamily: GoogleFonts.karla().fontFamily,
                          ),
                        ),
                        Text(
                          'Seja bem vindo, Magnum Bank sua paixão vale mais',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w300,
                            color: AppColors.textPrimary,
                            fontFamily: GoogleFonts.karla().fontFamily,
                          ),
                        ),
                      ],
                    ),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.asset(
                        'assets/img/avatar.png',
                        width: 42,
                        height: 42,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Expanded(
                  child: ListView.builder(
                    controller: scrollController,
                    itemCount: listPost.length,
                    itemBuilder: (context, index) {
                      return PostCard(
                        title: listPost[index].title!,
                        body: listPost[index].body!,
                        onSeeMore: () {
                          context.push(
                            AppRouter.details,
                            extra: listPost[index],
                          );
                        },
                      );
                    },
                  ),
                ),
                ValueListenableBuilder(
                  valueListenable: loanding,
                  builder: (context, isLoanding, _) {
                    return (isLoanding)
                        ? Positioned(
                          left: double.infinity,
                          bottom: 120,
                          child: Lottie.asset(
                            'assets/lottie/loading.json',
                            height: 50,
                          ),
                        )
                        : Container();
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
