import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';
import '../blocs/auth/auth_state.dart';

import 'home_page.dart';
import 'register_page.dart';

class LoginPage extends StatelessWidget{

  LoginPage({super.key});

  final email = TextEditingController();

  final password = TextEditingController();

  @override
  Widget build(BuildContext context){

    return Scaffold(

      appBar: AppBar(
        title: const Text("Login"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: BlocConsumer<AuthBloc,AuthState>(

          listener: (context,state){

            if(state is AuthSuccess){

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (_)=>const HomePage(),
                ),
              );

            }

            if(state is AuthFailed){

              ScaffoldMessenger.of(context).showSnackBar(

                SnackBar(
                  content: Text(state.message),
                ),

              );

            }

          },

          builder: (context,state){

            return Column(

              children: [

                TextField(
                  controller: email,
                  decoration: const InputDecoration(
                    labelText: "Email",
                  ),
                ),

                const SizedBox(height:20),

                TextField(
                  controller: password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                  ),
                ),

                const SizedBox(height:30),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    onPressed: (){

                      context.read<AuthBloc>().add(

                        LoginEvent(

                          email: email.text,

                          password: password.text,

                        ),

                      );

                    },

                    child: state is AuthLoading

                        ? const CircularProgressIndicator()

                        : const Text("LOGIN"),
                      
                  ),
                ),
                const SizedBox(height: 20),

                  TextButton(

                    onPressed: () {

                      Navigator.push(

                        context,

                        MaterialPageRoute(
                          builder: (_) => RegisterPage(),
                        ),

                      );

                    },

                    child: const Text(
                      "Belum punya akun? Register",
                    ),

                  ),

              ],

            );

          },

        ),

      ),

    );

  }

}