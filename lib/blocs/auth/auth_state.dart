import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable{

  @override
  List<Object?> get props => [];

}

class AuthInitial extends AuthState{}

class AuthLoading extends AuthState{}

class AuthSuccess extends AuthState{}

class AuthFailed extends AuthState{

  final String message;

  AuthFailed(this.message);

}

class LogoutSuccess extends AuthState{}