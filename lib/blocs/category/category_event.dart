abstract class CategoryEvent {}

class LoadCategoryEvent extends CategoryEvent {}

class AddCategoryEvent extends CategoryEvent{

  final String name;

  AddCategoryEvent(this.name);

}

class DeleteCategoryEvent extends CategoryEvent{

  final int id;

  DeleteCategoryEvent(this.id);

}

class UpdateCategoryEvent extends CategoryEvent{

  final int id;

  final String name;

  UpdateCategoryEvent(
    this.id,
    this.name,
  );

}