import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';
import '../blocs/auth/auth_state.dart';

import 'login_page.dart';

class RegisterPage extends StatelessWidget {

  RegisterPage({super.key});

  final name = TextEditingController();

  final email = TextEditingController();

  final password = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Register"),
      ),

      body: Padding(

        padding: const EdgeInsets.all(20),

        child: BlocConsumer<AuthBloc, AuthState>(

          listener: (context, state){

            if(state is AuthSuccess){

              ScaffoldMessenger.of(context).showSnackBar(

                const SnackBar(
                  content: Text("Register berhasil"),
                ),

              );

              Navigator.pushReplacement(

                context,

                MaterialPageRoute(
                  builder: (_) => LoginPage(),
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

          builder: (context, state){

            return Column(

              children: [

                TextField(
                  controller: name,
                  decoration: const InputDecoration(
                    labelText: "Nama",
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: email,
                  decoration: const InputDecoration(
                    labelText: "Email",
                  ),
                ),

                const SizedBox(height: 15),

                TextField(
                  controller: password,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                  ),
                ),

                const SizedBox(height: 25),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    onPressed: () {

                      context.read<AuthBloc>().add(

                        RegisterEvent(

                          name: name.text,

                          email: email.text,

                          password: password.text,

                        ),

                      );

                    },

                    child: state is AuthLoading
                        ? const CircularProgressIndicator()
                        : const Text("REGISTER"),

                  ),

                )

              ],

            );

          },

        ),

      ),

    );

  }

}