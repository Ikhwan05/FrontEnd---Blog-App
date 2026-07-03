import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/category_repository.dart';

import 'category_event.dart';
import 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent,CategoryState>{

  final CategoryRepository repository;

  CategoryBloc(this.repository):super(CategoryInitial()){

    on<LoadCategoryEvent>((event, emit) async{

      emit(CategoryLoading());

      final categories = await repository.getCategories();

      emit(CategoryLoaded(categories));

    });

    on<AddCategoryEvent>((event, emit) async{

      await repository.addCategory(event.name);

      final categories = await repository.getCategories();

      emit(CategoryLoaded(categories));

    });

    on<DeleteCategoryEvent>((event, emit) async{

      await repository.deleteCategory(event.id);

      final categories = await repository.getCategories();

      emit(CategoryLoaded(categories));

    });

    on<UpdateCategoryEvent>((event, emit) async {

      await repository.updateCategory(

        event.id,

        event.name,

      );

      final categories =
          await repository.getCategories();

      emit(CategoryLoaded(categories));

    });

  }

}