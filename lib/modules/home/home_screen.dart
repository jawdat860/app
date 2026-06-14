
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:a2zlibrary/modules/chemistry/chemistry_screen.dart';
import 'package:a2zlibrary/modules/math/math_screen.dart';
import 'package:a2zlibrary/modules/physic/physic_screen.dart';
import 'package:a2zlibrary/modules/science/science_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/style/colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AppCubit.get(context);
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(children: [
            Expanded(
              child: Row(
                children: [
                  itemBuilder(
                      top: 40,
                      name: cubit.specializationNames[0],
                      context: context,
                      widget: const MathScreen(),
                      image: "assets/images/2.png"),
                  itemBuilder(
                      top: 40,
                      name: cubit.specializationNames[1],
                      context: context,
                      widget: const ScienceScreen(),
                      image: "assets/images/1.png"),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Expanded(
              child: Row(
                children: [
                  itemBuilder(
                      bottom: 40,
                      name: cubit.specializationNames[2],
                      context: context,
                      widget: const PhysicScreen(),
                      image: 'assets/images/3.png'),
                  itemBuilder(
                      bottom: 40,
                      name: cubit.specializationNames[3],
                      context: context,
                      widget: const ChemistryScreen(),
                      image: 'assets/images/4.png'),
                ],
              ),
            )
          ]),
        );
      },
    );
  }
}

Widget itemBuilder({
  required String name,
  context,
  widget,
  double bottom = 0,
  double top = 0,
  required String? image,
}) {
  return Expanded(
    child: InkWell(
      onTap: () {
        navigateTo(context: context, widget: widget);
      },
      child: Container(
        child: Card(
          elevation: 10,
          margin:
              EdgeInsets.only(left: 15, right: 15, top: top, bottom: bottom),
          clipBehavior: Clip.antiAliasWithSaveLayer,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30.0),
          ),
          child: Container(
            height: double.infinity,
            decoration: BoxDecoration(
              // color: defaultColor,
              gradient: LinearGradient(
                colors: [
                  // Color.fromARGB(255, 1, 29, 51),
                  // 103041
                  // f4981a
                  const Color.fromARGB(255, 21, 71, 112),
                  defaultColor
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Center(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Image(image: AssetImage(image!)),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Text(
                      name,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ]),
            ),
          ),
        ),
      ),
    ),
  );
}
