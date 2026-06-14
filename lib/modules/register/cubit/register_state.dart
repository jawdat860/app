abstract class RegisterStates {}

class RegisterInitialState extends RegisterStates {}

class ChangeRegisterPassWordState extends RegisterStates {}

class ChangeRegisterSelectedOptionState extends RegisterStates {}

class RegisterLoadingState extends RegisterStates {}

class RegisterSuccessState extends RegisterStates {}

class RegisterErrorState extends RegisterStates {
  final dynamic error;

  RegisterErrorState(this.error);
}

class CreateUserLoadingState extends RegisterStates {}

class CreateUserSuccessState extends RegisterStates {
  final String? token;

  CreateUserSuccessState(this.token);
}

class CreateUserErrorState extends RegisterStates {
  final dynamic error;

  CreateUserErrorState(this.error);
}
