
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_cubit.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_state.dart';
import 'package:a2zlibrary/shared/style/icon_broken.dart';

class EditDataScreen extends StatelessWidget {
  const EditDataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminCubit, AdminState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = AdminCubit.get(context);
        return Scaffold(
          appBar: AppBar(),
          body: cubit.navBarScreen[cubit.currentIndex],
          bottomNavigationBar: BottomNavigationBar(
              currentIndex: cubit.currentIndex,
              onTap: (index) => cubit.changeCurrentIndex(index: index),
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(IconBroken.Plus), label: "Add"),
                BottomNavigationBarItem(
                    icon: Icon(IconBroken.Paper_Upload), label: "Upload"),
                BottomNavigationBarItem(
                    icon: Icon(IconBroken.Message), label: "Users"),
              ]),
        );
      },
    );
  }
}
