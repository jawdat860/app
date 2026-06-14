import 'package:a2zlibrary/model/user_model.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/network/remote/dio_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/modules/login/cubit/login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(context) => BlocProvider.of(context);

  bool isPass = true;
  IconData? suffix = Icons.visibility_outlined;
  // SocialLoginModel? SocialLoginModel;

  void changePassWord() {
    isPass = !isPass;
    if (isPass) {
      suffix = Icons.visibility_outlined;
    } else {
      suffix = Icons.visibility_off_outlined;
    }
    emit(LoginPassWordState());
  }

  void userLogin({
    required dynamic email,
    required dynamic password,
  }) {
    emit(LoginLoadingState());

    DioHelper.postData(url: 'login', data: {
      'password': password.trim(),
      'phone': email.trim(),

    }).then((value) {
      if (value == null) {
        emit(LoginErrorState());
        return;
      }
      if (value.statusCode != 200) {
        emit(LoginErrorState());
        return;
      }
      if (value.statusCode == 200) {
         UserModel userClass =
         UserModel.fromJson(value.data);
        CacheHelper.saveData(
             key: 'token', value: userClass.apitoken);

        emit(LoginSuccessState());
      }
    }).catchError((error, stacktrace) {
      if (kDebugMode) {
        print("error: $error\nstacktrace: $stacktrace,\n");
      }
      emit(LoginErrorState());
    });
    
    
    
    
    
  }
}
