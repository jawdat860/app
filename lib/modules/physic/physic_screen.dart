import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:a2zlibrary/modules/screens/subject_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/style/icon_broken.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhysicScreen extends StatelessWidget {
  const PhysicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    List<String> years = [
      "السنة الأولى",
      "السنة الثانية",
      "السنة الثالثة",
      "السنة الرابعة"
    ];

    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
              appBar: AppBar(),
              body: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemBuilder: (context, index) => Column(
                    children: [
                      itemBuilder(
                        context: context,
                        name: years[index],
                        onTap: () {
                          cubit.changeExpanded(index);
                        },
                        icon: cubit.isChapterExpanded[index]
                            ? IconBroken.Arrow___Down_Circle
                            : IconBroken.Arrow___Left_Circle,
                        isExpanded: cubit.isChapterExpanded[index],
                        containerHeight:
                            cubit.isChapterExpanded[index] ? 90 : 50,
                        firstButtonFunction: () {
                          if (state is! AppGetSubjectsDataLoadingState) {
                            cubit
                                .getSubjectsData(
                                    specialization: 2, season: 0, year: index)
                                .then((value) {
                              navigateTo(
                                  context: context, widget: SubjectScreen());
                            });
                          } else {
                            showToast(
                                message: "loading", state: ToastStates.WARNING);
                          }
                        },
                        secondButtonFunction: () {
                          if (state is! AppGetSubjectsDataLoadingState) {
                            cubit
                                .getSubjectsData(
                                    specialization: 2, season: 1, year: index)
                                .then((value) {
                              navigateTo(
                                  context: context, widget: SubjectScreen());
                            });
                          } else {
                            showToast(
                                message: "loading", state: ToastStates.WARNING);
                          }
                        },
                      ),
                    ],
                  ),
                  itemCount: years.length,
                ),
              )),
        );
      },
    );
  }
}
