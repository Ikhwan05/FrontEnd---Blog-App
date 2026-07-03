import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/post_repository.dart';

import 'post_event.dart';
import 'post_state.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  final PostRepository repository;

  PostBloc(this.repository) : super(PostInitial()) {

    on<LoadPostEvent>((event, emit) async {

      emit(PostLoading());

      try {

        final posts = await repository.getPosts();

        emit(PostLoaded(posts));

      } catch (e) {

        emit(PostError(e.toString()));

      }

    });

    on<AddPostEvent>((event, emit) async {

      emit(PostLoading());

      bool success = await repository.addPost(
        categoryId: event.categoryId,
        title: event.title,
        content: event.content,
      );

      if(success){

        final posts = await repository.getPosts();

        emit(PostLoaded(posts));

      }else{

        emit(PostError("Gagal menambah artikel"));

      }

    });

    on<DeletePostEvent>((event, emit) async {

      emit(PostLoading());

      bool success = await repository.deletePost(event.id);

      if(success){

        final posts = await repository.getPosts();

        emit(PostLoaded(posts));

      }else{

        emit(PostError("Gagal menghapus"));

      }

    });

    on<UpdatePostEvent>((event, emit) async {

      emit(PostLoading());

      bool success = await repository.updatePost(

        id: event.id,
        categoryId: event.categoryId,
        title: event.title,
        content: event.content,

      );

      if(success){

        final posts = await repository.getPosts();

        emit(PostLoaded(posts));

      }else{

        emit(PostError("Gagal update artikel"));

      }

    });

  }
}