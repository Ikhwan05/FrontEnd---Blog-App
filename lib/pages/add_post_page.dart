import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/category/category_bloc.dart';
import '../blocs/category/category_event.dart';
import '../blocs/category/category_state.dart';

import '../blocs/post/post_bloc.dart';
import '../blocs/post/post_event.dart';

class AddPostPage extends StatefulWidget {
  const AddPostPage({super.key});

  @override
  State<AddPostPage> createState() => _AddPostPageState();
}

class _AddPostPageState extends State<AddPostPage> {

  final title = TextEditingController();
  final content = TextEditingController();

  int? categoryId;

  @override
  void initState() {
    super.initState();

    context.read<CategoryBloc>().add(
      LoadCategoryEvent(),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Tambah Artikel"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: BlocBuilder<CategoryBloc, CategoryState>(

          builder: (context, state) {

            if (state is CategoryLoading) {

              return const Center(
                child: CircularProgressIndicator(),
              );

            }

            if (state is CategoryLoaded) {

              if (state.categories.isEmpty) {

                return const Center(
                  child: Text("Belum ada kategori.\nSilakan tambah kategori terlebih dahulu."),
                );

              }

              categoryId ??= state.categories.first.id;

              return SingleChildScrollView(

                child: Column(

                  children: [

                    DropdownButtonFormField<int>(

                      value: categoryId,

                      decoration: const InputDecoration(
                        labelText: "Kategori",
                        border: OutlineInputBorder(),
                      ),

                      items: state.categories.map((category) {

                        return DropdownMenuItem(

                          value: category.id,

                          child: Text(category.name),

                        );

                      }).toList(),

                      onChanged: (value) {

                        setState(() {

                          categoryId = value;

                        });

                      },

                    ),

                    const SizedBox(height:20),

                    TextField(

                      controller: title,

                      decoration: const InputDecoration(

                        labelText: "Judul",

                        border: OutlineInputBorder(),

                      ),

                    ),

                    const SizedBox(height:20),

                    TextField(

                      controller: content,

                      maxLines: 6,

                      decoration: const InputDecoration(

                        labelText: "Isi Artikel",

                        border: OutlineInputBorder(),

                      ),

                    ),

                    const SizedBox(height:30),

                    SizedBox(

                      width: double.infinity,

                      child: ElevatedButton(

                        onPressed: () {

                          if (title.text.isEmpty ||
                              content.text.isEmpty ||
                              categoryId == null) {

                            ScaffoldMessenger.of(context).showSnackBar(

                              const SnackBar(

                                content: Text("Semua field wajib diisi"),

                              ),

                            );

                            return;

                          }

                          context.read<PostBloc>().add(

                            AddPostEvent(

                              categoryId: categoryId!,

                              title: title.text,

                              content: content.text,

                            ),

                          );

                          Navigator.pop(context);

                        },

                        child: const Text("SIMPAN"),

                      ),

                    ),

                  ],

                ),

              );

            }

            if (state is CategoryError) {

              return Center(
                child: Text(state.message),
              );

            }

            return const SizedBox();

          },

        ),

      ),

    );

  }

}