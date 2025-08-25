import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:magnum_app/app/theme/app_colors.dart';
import 'package:magnum_app/app/theme/app_text_styles.dart';
import 'package:magnum_app/features/posts/domain/entities/post_entity.dart';
import 'package:magnum_app/features/posts/presentation/bloc/post_bloc.dart';
import 'package:magnum_app/features/posts/presentation/components/author_card_component.dart';
import 'package:magnum_app/features/posts/presentation/components/post_details_card.dart';
import 'package:magnum_app/features/posts/presentation/event/post_event.dart';
import 'package:magnum_app/features/posts/presentation/state/post_state.dart';

class PostDetailsPage extends StatefulWidget {
  final PostEntity post;
  const PostDetailsPage({super.key, required this.post});

  @override
  State<PostDetailsPage> createState() => _PostDetailsPageState();
}

class _PostDetailsPageState extends State<PostDetailsPage> {
  late final PostBloc postBloc;

  @override
  void initState() {
    super.initState();
    postBloc = GetIt.I.get<PostBloc>();
    postBloc.add(GetPostDetailsEvent(userId: widget.post.userId!));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text('Detalhes do Post', style: AppTextStyles.subtitle1),
        backgroundColor: AppColors.backgroundForm,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.textPrimary,
          ),
          onPressed: () {
            context.pop();
          },
        ),
      ),
      body: BlocProvider(
        create: (context) => postBloc,
        child: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            if (state is PostLoadingState) {
              return Center(
                child: Lottie.asset('assets/lottie/loading.json', height: 200),
              );
            }
            if (state is PostAuthorSucessState) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      AuthorCard(authorName: state.author.name),
                      PostDetailsCard(
                        title: widget.post.title!,
                        body: widget.post.body!,
                      ),
                    ],
                  ),
                ),
              );
            }
            return SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
