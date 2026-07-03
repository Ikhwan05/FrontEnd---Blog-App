import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadPostEvent extends PostEvent {}

class AddPostEvent extends PostEvent {

  final int categoryId;
  final String title;
  final String content;

  AddPostEvent({
    required this.categoryId,
    required this.title,
    required this.content,
  });

}

class DeletePostEvent extends PostEvent {

  final int id;

  DeletePostEvent(this.id);

}

class UpdatePostEvent extends PostEvent {

  final int id;
  final int categoryId;
  final String title;
  final String content;

  UpdatePostEvent({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.content,
  });

}