import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'blocs/auth/auth_bloc.dart';
import 'blocs/category/category_bloc.dart';
import 'blocs/post/post_bloc.dart';

import 'repositories/auth_repository.dart';
import 'repositories/category_repository.dart';
import 'repositories/post_repository.dart';

import 'pages/login_page.dart';

void main(){

  runApp(

    MyApp(),

  );

}

class MyApp extends StatelessWidget{

  MyApp({super.key});

  final repository = AuthRepository();

  @override
  Widget build(BuildContext context){

    return MultiBlocProvider(

      providers: [

        BlocProvider(

          create: (_)=>AuthBloc(repository),

        ),
        BlocProvider(

            create: (_) => PostBloc(PostRepository()),
            
        ),
        BlocProvider(

          create: (_) => CategoryBloc(

            CategoryRepository(),

          ),

        ),

      ],

      child: MaterialApp(

        debugShowCheckedModeBanner: false,

        home: LoginPage(),

      ),

    );

  }

}