
import 'package:a2zlibrary/modules/admins/screen/admins_screen.dart';
import 'package:a2zlibrary/modules/admins/screen/edit_data_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
//import 'package:a2zlibrary/modules/admins/screen/admins_screen.dart';
//import 'package:a2zlibrary/modules/admins/screen/edit_data_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/components/constants.dart';
import 'package:a2zlibrary/shared/style/colors.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        // ignore: unused_local_variable
        String ? point;
        if (cubit.userPoint == null) {
          point = cubit.userPoint ?? "0";
        }

        return Directionality(
          textDirection: TextDirection.rtl,
          child: myCondition(
            condition: cubit.userModel != null,
            builder: Scaffold(
              appBar: AppBar(
                title: Text(
                  "عدد النقاط: ${cubit.userPoint ?? ""}",
                  overflow: TextOverflow.ellipsis,
                ),
                actions: [
                  if (cubit.isAdmin) ...[
                    IconButton(
                        onPressed: () {
                          if (adminPass) {
                            navigateTo(
                                context: context,
                                widget: const EditDataScreen());
                          } else {
                            navigateTo(
                                context: context, widget: const AdminsScreen());
                          }
                        },
                        icon: const Icon(Icons.lock_outline)),
                  ]
                ],
              ),
              body: cubit.navBarScreen[cubit.currentIndex],
              bottomNavigationBar: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(25)),
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 20,
                        color: Colors.black.withOpacity(.1),
                      )
                    ],
                  ),
                  child: Theme(
                    data: Theme.of(context)
                        .copyWith(dividerColor: Colors.transparent),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 15.0, vertical: 8),
                          child: GNav(
                            onTabChange: (index) =>
                                cubit.changeCurrentIndex(index: index),
                            selectedIndex: cubit.currentIndex,
                            tabBorderRadius: 25,
                            color: Colors.grey,
                            activeColor: defaultColor,
                            iconSize: 24,
                            tabBackgroundColor: defaultColor.withOpacity(0.1),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15, vertical: 5),
                            tabs: cubit.navBarItem,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
