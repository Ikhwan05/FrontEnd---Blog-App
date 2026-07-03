import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/category/category_bloc.dart';
import '../blocs/category/category_event.dart';
import '../blocs/category/category_state.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {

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
        title: const Text("Category"),
      ),

      body: BlocBuilder<CategoryBloc, CategoryState>(

        builder: (context, state){

          if(state is CategoryLoading){

            return const Center(
              child: CircularProgressIndicator(),
            );

          }

          if(state is CategoryLoaded){

            if(state.categories.isEmpty){

              return const Center(
                child: Text("Belum ada kategori"),
              );

            }

            return ListView.builder(

              itemCount: state.categories.length,

              itemBuilder: (context,index){

                final category = state.categories[index];

                return Card(

                  margin: const EdgeInsets.all(10),

                  child: ListTile(

                    title: Text(category.name),

                    trailing: PopupMenuButton<int>(

                      onSelected: (value){

                        if(value==1){

                          final controller =
                              TextEditingController(
                            text: category.name,
                          );

                          showDialog(

                            context: context,

                            builder: (_){

                              return AlertDialog(

                                title: const Text(
                                  "Edit Category",
                                ),

                                content: TextField(

                                  controller: controller,

                                ),

                                actions: [

                                  ElevatedButton(

                                    onPressed: (){

                                      context.read<CategoryBloc>().add(

                                        UpdateCategoryEvent(

                                          category.id,

                                          controller.text,

                                        ),

                                      );

                                      Navigator.pop(context);

                                    },

                                    child: const Text(
                                      "Update",
                                    ),

                                  )

                                ],

                              );

                            },

                          );

                        }

                        if(value==2){

                          context.read<CategoryBloc>().add(

                            DeleteCategoryEvent(category.id),

                          );

                        }

                      },

                      itemBuilder: (context)=>[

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

          if(state is CategoryError){

            return Center(
              child: Text(state.message),
            );

          }

          return const SizedBox();

        },

      ),

      floatingActionButton: FloatingActionButton(

        child: const Icon(Icons.add),

        onPressed: (){

          showDialog(

            context: context,

            builder: (_){

              final controller = TextEditingController();

              return AlertDialog(

                title: const Text("Tambah Category"),

                content: TextField(

                  controller: controller,

                  decoration: const InputDecoration(

                    hintText: "Nama Category",

                  ),

                ),

                actions: [

                  TextButton(

                    onPressed: (){

                      Navigator.pop(context);

                    },

                    child: const Text("Batal"),

                  ),

                  ElevatedButton(

                    onPressed: (){

                      context.read<CategoryBloc>().add(

                        AddCategoryEvent(

                          controller.text,

                        ),

                      );

                      Navigator.pop(context);

                    },

                    child: const Text("Simpan"),

                  ),

                ],

              );

            },

          );

        },

      ),

    );

  }

}