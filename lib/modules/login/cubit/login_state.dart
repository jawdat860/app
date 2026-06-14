abstract class LoginState {}

class LoginInitialState extends LoginState {}

class LoginLoadingState extends LoginState {}

class LoginSuccessState extends LoginState {


  LoginSuccessState();
}

class LoginErrorState extends LoginState {


  LoginErrorState();
}

class LoginPassWordState extends LoginState {}
