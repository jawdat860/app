import 'package:a2zlibrary/layout/layout_screen.dart';

import 'package:a2zlibrary/modules/register/register_screen.dart';
import 'package:a2zlibrary/shared/style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/modules/login/cubit/login_cubit.dart';
import 'package:a2zlibrary/modules/login/cubit/login_state.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';

import '../../shared/components/constants.dart';

// ignore: must_be_immutable
class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  var emailController = TextEditingController();
  var passController = TextEditingController();
  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state is LoginSuccessState) {

            navigateAndFinish(
                 context: context, widget: const LayoutScreen());

            // CacheHelper.saveData(key: "uID", value: state.uID).then(
            //   (value) {
            //     // uID = state.uID!;
            //     //
            //   },
            // );
          }
          if (state is LoginErrorState) {
             showToast(
                message: "حدث خطأ", state: ToastStates.ERROR);
          }
        },
        builder: (context, state) {
          LoginCubit cubit = LoginCubit.get(context);
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.all(30.0),
                child: Form(
                  key: formKey,
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                                child: Image(
                                    width: 200,
                                    height: 200,
                                    image:
                                        AssetImage("assets/images/logo.png"))),
                            const SizedBox(
                              height: 15,
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            defaultTextForm(
                              controller: emailController,
                              label: "رقم الهاتف ",
                              type: TextInputType.emailAddress,
                              prefix: Icons.phone,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "الرجاء ادخال  رقم الهاتف";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            defaultTextForm(
                              controller: passController,
                              label: "كلمة المرور",
                              type: TextInputType.visiblePassword,
                              prefix: Icons.password_outlined,
                              suffix: cubit.suffix,
                              onSubmitted: (value) {
                                if (formKey.currentState!.validate()) {
                                  cubit.userLogin(
                                    email: emailController.text,
                                    password: passController.text,
                                  );
                                  print(emailController.text);
                                  print(passController.text);
                                }
                                return null;
                              },
                              suffixPressed: () {
                                cubit.changePassWord();
                              },
                              isPassword: cubit.isPass,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return "كلمة المرور قصيرة جدا!";
                                }
                                return null;
                              },
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            myCondition(
                              condition: state is! LoginLoadingState,
                              builder: defaultButton(
                                fontWeight: FontWeight.w700,
                                raduis: 25,
                                text: "تسجيل الدخول",
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    cubit.userLogin(
                                      email: emailController.text,
                                      password: passController.text,
                                    );

                                    print(emailController.text);
                                    print(passController.text);
                                  }
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            Center(
                              child: defaultTextButton(
                                data: "ليس لدي حساب؟",
                                color: defaultColor,
                                function: () {
                                  navigateAndFinish(
                                      context: context,
                                      widget: RegisterScreen());
                                },
                                size: 18,
                              ),
                            ),
                          ]),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
