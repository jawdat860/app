import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:a2zlibrary/modules/login/login_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/components/constants.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/style/colors.dart';
import 'package:a2zlibrary/shared/style/icon_broken.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // return Container();
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        var model = cubit.userModel;
        var SpecializationController = TextEditingController();
        var uIDController = TextEditingController();
        var phoneController = TextEditingController();
        uIDController.text = uID;
        SpecializationController.text = cubit.userModel!.specialization;
        phoneController.text = cubit.userModel!.phone;
        // var pointController = TextEditingController();

        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                SizedBox(
                  height: 190,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          height: 140,
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            // image: DecorationImage(
                            //     image: NetworkImage(model!.cover.toString()),
                            //     fit: BoxFit.cover),
                          ),
                        ),
                      ),
                      CircleAvatar(
                        radius: 70,
                        backgroundColor: defaultColor,
                        child: CircleAvatar(
                          radius: 64,
                          backgroundColor:
                              Theme.of(context).scaffoldBackgroundColor,
                          child: Icon(
                            IconBroken.Profile,
                            size: 95,
                            color: defaultColor,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  model!.name.toString(),
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 40,
                      color: defaultColor),
                ),
                const SizedBox(
                  height: 15,
                ),
                Text(
                  "your point: ${cubit.userPoint}",
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                      color: defaultColor),
                ),
                const SizedBox(
                  height: 20,
                ),
                defaultTextForm(
                  controller: SpecializationController,
                  label: "specialization",
                  type: TextInputType.name,
                  prefix: Icons.book_outlined,
                ),


                const SizedBox(
                  height: 20,
                ),
                defaultTextForm(
                  controller: phoneController,
                  label: "Phone",
                  type: TextInputType.phone,
                  prefix: IconBroken.Call,
                ),  const SizedBox(
                  height: 20,
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: defaultColor,
                      borderRadius: BorderRadius.all(Radius.circular(25))),
                  child: defaultTextButton(
                      data: "تعديل حسابي",
                      color: Colors.white,
                      size: 18,
                      function: () {

                      }),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: defaultColor,
                      borderRadius: BorderRadius.all(Radius.circular(25))),
                  child: defaultTextButton(
                      data: "تسجيل خروج",
                      color: Colors.white,
                      size: 18,
                      function: () {
                        CacheHelper.removeData(key: "token").then((value) {
                          navigateAndFinish(
                              context: context, widget: LoginScreen());
                        });
                      }),
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
