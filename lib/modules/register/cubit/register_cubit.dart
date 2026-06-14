import 'package:a2zlibrary/model/user_model.dart';
import 'package:a2zlibrary/modules/register/cubit/register_state.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/network/remote/dio_helper.dart';
import 'package:flutter/foundation.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialState());

  static RegisterCubit get(context) => BlocProvider.of(context);
  IconData? suffix = Icons.visibility_outlined;

  bool isPass = true;
  void changePassWord() {
    isPass = !isPass;
    if (isPass) {
      suffix = Icons.visibility_outlined;
    } else {
      suffix = Icons.visibility_off_outlined;
    }
    emit(ChangeRegisterPassWordState());
  }

  String? selectedOption;
  void changeSelectedOption(String? value) {
    selectedOption = value;
    emit(ChangeRegisterSelectedOptionState());
  }

  void createUser({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String uID,
    required String specialization,
  }) {
    emit(CreateUserLoadingState());


    // FirebaseFirestore.instance
    //     .collection("users")
    //     .doc(uID)
    //     .set(model.toMap())
    //     .then((value) {
    //   emit(CreateUserSuccessState(model.uID));
    // }).catchError((error) {
    //   print("error: ${error.toString()}");
    //   emit(CreateUserErrorState(error));
    // });
  }

  void userRegister({
    required String name,

    required String password,
    required String phone,
    required String specialization,
  }) {
    emit(RegisterLoadingState());
    // FirebaseFirestore.instance
    //     .collection("users")
    //     .doc(phone)
    //     .get()
    //     .then((doc) => {
    //           if (doc.exists)
    //             {
    //               showToast(
    //                   message: 'رقم الهاتف مستخدم بالفعل',
    //                   state: ToastStates.ERROR),
    //               emit(CreateUserErrorState("رقم الهاتف مستخدم بالفعل"))
    //             }
    //           else
    //             {
    //               // FirebaseAuth.instance
    //               //     .createUserWithEmailAndPassword(
    //               //         email: email, password: password)
    //               //     .then((value) {
    //               //   print(value.user?.email);
    //               //   print(value.user?.uid);
    //               //   createUser(
    //               //       name: name,
    //               //       email: email,
    //               //       password: password,
    //               //       phone: phone,
    //               //       specialization: specialization,
    //               //       uID: "${value.user?.uid.toString()}");
    //               // }).catchError((error) {
    //               //   print("error: ${error.toString()}");
    //               //   emit(RegisterErrorState(error));
    //               // })
    //             }
    //         });




    DioHelper.postData(url: 'register', data: {
      'password': password.trim(),
      'phone': phone.trim(),
      "name":name.trim(),

      "spec":specialization

    }).then((value) {

      print(value);
      if (value == null) {
        emit(RegisterErrorState("حدث خطا"));
        return;
      }
      if (value.statusCode != 200) {
        emit(RegisterErrorState("حدث خطأ"));
        return;
      }
      if(value.statusCode == 403){

                      showToast(
                          message: 'رقم الهاتف مستخدم بالفعل',
                          state: ToastStates.ERROR);
                      emit(CreateUserErrorState("رقم الهاتف مستخدم بالفعل"));

                      return;
      }
      if (value.statusCode == 200) {
        UserModel userClass =
        UserModel.fromJson(value.data);
        CacheHelper.saveData(
            key: 'token', value: userClass.apitoken);

        emit(CreateUserSuccessState(userClass.apitoken));
      }
    }).catchError((error, stacktrace) {

      if (kDebugMode) {
        print("error: $error\nstacktrace: $stacktrace,\n");
      }

      emit(RegisterErrorState(error));
    });
















  }
}
