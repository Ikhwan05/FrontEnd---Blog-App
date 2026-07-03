import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/post/post_bloc.dart';
import '../blocs/post/post_event.dart';
import '../blocs/post/post_state.dart';

import 'add_post_page.dart';
import 'category_page.dart';
import 'edit_post_page.dart';
import 'login_page.dart';

import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';
import '../blocs/auth/auth_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  void initState() {
    super.initState();

    context.read<PostBloc>().add(
      LoadPostEvent(),
    );
  }

  @override
  Widget build(BuildContext context) {

    return BlocListener<AuthBloc, AuthState>(

      listener: (context, state) {

        if (state is LogoutSuccess) {

          Navigator.pushAndRemoveUntil(

            context,

            MaterialPageRoute(

              builder: (_) => LoginPage(),

            ),

            (route) => false,

          );

        }

      },

      child: Scaffold(

        appBar: AppBar(

          title: const Text("Blog App"),

          actions: [

            IconButton(

              icon: const Icon(Icons.category),

              onPressed: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) => const CategoryPage(),

                  ),

                );

              },

            ),

            IconButton(

              icon: const Icon(Icons.logout),

              onPressed: () {

                context.read<AuthBloc>().add(

                  LogoutEvent(),

                );

              },

            ),

          ],

        ),

        body: BlocBuilder<PostBloc, PostState>(

          builder: (context, state) {

            if (state is PostLoading) {

              return const Center(

                child: CircularProgressIndicator(),

              );

            }

            if (state is PostLoaded) {

              if (state.posts.isEmpty) {

                return const Center(

                  child: Text("Belum ada artikel"),

                );

              }

              return ListView.builder(

                itemCount: state.posts.length,

                itemBuilder: (context, index) {

                  final post = state.posts[index];

                  return Card(

                    margin: const EdgeInsets.symmetric(

                      horizontal: 10,

                      vertical: 6,

                    ),

                    child: ListTile(

                      title: Text(

                        post.title,

                        style: const TextStyle(

                          fontWeight: FontWeight.bold,

                        ),

                      ),

                      subtitle: Column(

                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [

                          const SizedBox(height: 5),

                          Text(

                            "Kategori : ${post.category.name}",

                            style: const TextStyle(

                              fontWeight: FontWeight.w500,

                            ),

                          ),

                          const SizedBox(height: 5),

                          Text(post.content),

                        ],

                      ),

                      trailing: PopupMenuButton<int>(

                        onSelected: (value) {

                          if (value == 1) {

                            Navigator.push(

                              context,

                              MaterialPageRoute(

                                builder: (_) => EditPostPage(

                                  post: post,

                                ),

                              ),

                            );

                          }

                          if (value == 2) {

                            context.read<PostBloc>().add(

                              DeletePostEvent(post.id),

                            );

                          }

                        },

                        itemBuilder: (context) => [

                          const PopupMenuItem(

                            value: 1,

                            child: Text("Edit"),

                          ),

                          const PopupMenuItem(

                            value: 2,

                            child: Text("Delete"),

                          ),

                        ],

                      ),

                    ),

                  );

                },

              );

            }

            if (state is PostError) {

              return Center(

                child: Text(state.message),

              );

            }

            return const SizedBox();

          },

        ),

        floatingActionButton: FloatingActionButton(

          onPressed: () {

            Navigator.push(

              context,

              MaterialPageRoute(

                builder: (_) => const AddPostPage(),

              ),

            );

          },

          child: const Icon(Icons.add),

        ),

      ),

    );

  }

}