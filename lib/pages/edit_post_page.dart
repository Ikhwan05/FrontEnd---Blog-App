import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/post/post_bloc.dart';
import '../blocs/post/post_event.dart';
import '../models/post_model.dart';

class EditPostPage extends StatefulWidget {

  final PostModel post;

  const EditPostPage({
    super.key,
    required this.post,
  });

  @override
  State<EditPostPage> createState() => _EditPostPageState();
}

class _EditPostPageState extends State<EditPostPage> {

  late TextEditingController title;
  late TextEditingController content;

  @override
  void initState() {
    super.initState();

    title = TextEditingController(text: widget.post.title);
    content = TextEditingController(text: widget.post.content);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Edit Artikel"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            TextField(
              controller: title,
              decoration: const InputDecoration(
                labelText: "Judul",
              ),
            ),

            const SizedBox(height:20),

            TextField(
              controller: content,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: "Isi Artikel",
              ),
            ),

            const SizedBox(height:30),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton(

                onPressed: (){

                  context.read<PostBloc>().add(

                    UpdatePostEvent(

                      id: widget.post.id,

                      categoryId: widget.post.category.id,

                      title: title.text,

                      content: content.text,

                    ),

                  );

                  Navigator.pop(context);

                },

                child: const Text("UPDATE"),

              ),

            )

          ],

        ),

      ),

    );

  }

}