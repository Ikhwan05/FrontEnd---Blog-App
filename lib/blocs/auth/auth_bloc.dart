import 'package:flutter_bloc/flutter_bloc.dart';

import '../../repositories/auth_repository.dart';

import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent,AuthState>{

  final AuthRepository repository;

  AuthBloc(this.repository):super(AuthInitial()){

    on<LoginEvent>((event, emit) async{

      emit(AuthLoading());

      bool success = await repository.login(
        event.email,
        event.password,
      );

      if(success){

        emit(AuthSuccess());

      }else{

        emit(AuthFailed("Login gagal"));

      }

    });

    on<RegisterEvent>((event, emit) async {

    emit(AuthLoading());

    bool success = await repository.register(

      event.name,
      event.email,
      event.password,

    );

    if(success){

      emit(AuthSuccess());

    }else{

      emit(AuthFailed("Register gagal"));

    }

    });

    on<LogoutEvent>((event, emit) async {

      emit(AuthLoading());

      await repository.logout();

      emit(LogoutSuccess());

    });
    
  }

}