import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_architech/core/di/injection.dart';
import 'package:flutter_architech/presentation/bloc/post_bloc.dart';
import 'package:flutter_architech/presentation/bloc/post_event.dart';
import 'package:flutter_architech/presentation/bloc/post_state.dart';
import 'package:flutter_architech/presentation/pages/post_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PostBloc>()..add(FetchPostsEvent()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Posts (Clean + MVVM)')),
        body: BlocBuilder<PostBloc, PostState>(
          builder: (context, state) {
            if (state is PostLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is PostLoaded) {
              return ListView.builder(
                itemCount: state.posts.length,
                itemBuilder: (context, index) {
                  final post = state.posts[index];
                  // List item entrance animation
                  return TweenAnimationBuilder(
                    tween: Tween<double>(begin: 0, end: 1),
                    duration: Duration(
                      milliseconds: 300 + (index * 50).clamp(0, 500),
                    ),
                    builder: (context, double val, child) {
                      return Opacity(
                        opacity: val,
                        child: Transform.translate(
                          offset: Offset(0, 50 * (1 - val)),
                          child: child,
                        ),
                      );
                    },
                    child: Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      child: ListTile(
                        title: Hero(
                          tag: 'title_${post.id}',
                          child: Material(
                            color: Colors.transparent,
                            child: Text(
                              post.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        subtitle: Text(
                          post.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            PageRouteBuilder(
                              transitionDuration: const Duration(
                                milliseconds: 500,
                              ),
                              pageBuilder:
                                  (context, animation, secondaryAnimation) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: PostDetailPage(post: post),
                                    );
                                  },
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              );
            } else if (state is PostError) {
              return Center(child: Text('Error: ${state.message}'));
            }
            return const SizedBox.shrink();
          },
        ),
        floatingActionButton: Builder(
          builder: (context) {
            return FloatingActionButton(
              onPressed: () {
                context.read<PostBloc>().add(FetchPostsEvent());
              },
              child: const Icon(Icons.refresh),
            );
          },
        ),
      ),
    );
  }
}
