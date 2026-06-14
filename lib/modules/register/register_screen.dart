//import 'package:a2zlibrary/layout/layout_screen.dart';
import 'package:a2zlibrary/layout/layout_screen.dart';
import 'package:a2zlibrary/modules/login/login_screen.dart';
import 'package:a2zlibrary/modules/register/cubit/register_cubit.dart';
import 'package:a2zlibrary/modules/register/cubit/register_state.dart';
import 'package:a2zlibrary/shared/components/constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/style/colors.dart';

// ignore: must_be_immutable
class RegisterScreen extends StatelessWidget {
  RegisterScreen({super.key});
  var emailController = TextEditingController();
  var passController = TextEditingController();
  var specializationController = TextEditingController();
  var nameController = TextEditingController();
  var phoneController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterStates>(
        listener: (context, state) {
          if (state is CreateUserSuccessState) {
            // CacheHelper.saveData(key: "uID", value: state.uID).then(
            //   (value) {
            //     uID = state.uID!;
            //
            //
            //   },
            // );

            navigateAndFinish(
                       context: context, widget: const LayoutScreen());


          }
          if (state is RegisterErrorState) {
            showToast(
                message: state.error.toString(), state: ToastStates.ERROR);
          }
          if (state is CreateUserErrorState) {
            showToast(
                message: state.error.toString(), state: ToastStates.ERROR);
          }
        },
        builder: (context, state) {
          RegisterCubit cubit = RegisterCubit.get(context);
          List<String> specializationName = [
            "رياضيات",
            "علوم",
            "فيزياء",
            "كيمياء"
          ];
          return Directionality(
            textDirection: TextDirection.rtl,
            child: Scaffold(
              body: Center(
                child: Padding(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  child: SingleChildScrollView(
                    child: Form(
                      key: formKey,
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Center(
                                child: Image(
                                    width: 200,
                                    height: 200,
                                    image:
                                        AssetImage("assets/images/logo.png"))),
                            defaultTextForm(
                                controller: nameController,
                                label: "الاسم الثلاثي",
                                type: TextInputType.name,
                                prefix: Icons.perm_identity,
                                validator: (value) {
                                  final fullNameRegex =
                                      RegExp(r'^\S+\s+\S+\s+\S+$');
                                  if (value == null || value.isEmpty) {
                                    return "الرجاء اخال الاسم الثلاثي";
                                  } else if (!fullNameRegex.hasMatch(value)) {
                                    return "الرجاء اخال الاسم الثلاثي";
                                  }
                                  return null;
                                }),

                            const SizedBox(
                              height: 15,
                            ),
                            defaultTextForm(
                                controller: passController,
                                label: "كلمة السر",
                                type: TextInputType.visiblePassword,
                                suffix: cubit.suffix,
                                suffixPressed: () {
                                  cubit.changePassWord();
                                },
                                isPassword: cubit.isPass,
                                prefix: Icons.password_outlined,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "الرجاء ادخال كلمة السر";
                                  }
                                  return null;
                                }),
                            const SizedBox(
                              height: 15,
                            ),
                            DropdownButtonFormField(
                              value: cubit.selectedOption,
                              items: specializationName.map((option) {
                                return DropdownMenuItem<String>(
                                  alignment: AlignmentDirectional.topEnd,
                                  value: option,
                                  child: Text(
                                    option,
                                    style: TextStyle(color: defaultColor),
                                  ),
                                );
                              }).toList(),
                              decoration: InputDecoration(
                                prefixIcon: const Icon(Icons.book_outlined),
                                counterStyle: TextStyle(color: defaultColor),
                                labelText: 'الاختصاص',
                                border: const OutlineInputBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(25))),
                              ),
                              onChanged: (value) {
                                cubit.changeSelectedOption(value);
                              },
                            ),
                            const SizedBox(
                              height: 15,
                            ),
                            defaultTextForm(
                                controller: phoneController,
                                label: "رقم الهاتف",
                                type: TextInputType.phone,
                                prefix: Icons.phone_enabled_outlined,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return "الرجاء ادخال رقم الهاتف";
                                  } else if (value.length != 10 ||
                                      !value.startsWith('09')) {
                                    return "الرجاء ادخال رقم هاتف صالح يتكون من 10 أرقام ويبدأ بـ 09";
                                  }

                                  return null;
                                }),
                            const SizedBox(
                              height: 15,
                            ),
                            myCondition(
                              condition: state is! CreateUserLoadingState,
                              builder: defaultButton(
                                raduis: 25,
                                text: "انشاء حساب",
                                fontSize: 18,
                                onPressed: () {
                                  if (formKey.currentState!.validate()) {
                                    cubit.userRegister(
                                      name: nameController.text,

                                      password: passController.text,
                                      phone: phoneController.text,
                                      specialization:
                                          cubit.selectedOption.toString(),
                                    );
                                  }
                                },
                              ),
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            Center(
                              child: defaultTextButton(
                                  data: "لدي حساب مسبق",
                                  size: 18,
                                  color: defaultColor,
                                  function: () {
                                    navigateAndFinish(
                                        context: context,
                                        widget: LoginScreen());
                                  }),
                            )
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
