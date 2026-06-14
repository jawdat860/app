import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:a2zlibrary/modules/screens/lectures_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubjectScreen extends StatelessWidget {
  const SubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = AppCubit.get(context);
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            appBar: AppBar(),
            body: Padding(
              padding: EdgeInsets.all(8),
              child: ListView.builder(
                itemBuilder: (context, index) => itemBuilder(
                  onTap: () {
                    if (state is! AppGetLectureDataLoadingState) {
                      cubit
                          .getFileNames(
                        subjectName: cubit.subjectNames[index].name,
                        seasonName: cubit.seasonName,
                        specializationName: cubit.specializationName,
                        yearName: cubit.yearNumber,
                      )
                          .then(
                        (value) {
                          if (cubit.lessons.isNotEmpty) {
                            navigateTo(
                                context: context,
                                widget: LecturesScreen(
                                  subjectIndex: index,
                                ));
                          } else {
                            showToast(
                                message: "لا يوجد محاضرات",
                                state: ToastStates.WARNING);
                          }
                        },
                      );
                    } else {
                      showToast(message: "انتظر", state: ToastStates.WARNING);
                    }
                  },
                  context: context,
                  name: cubit.subjectNames[index].name,
                ),
                itemCount: cubit.subjectNames.length,
              ),
            ),
          ),
        );
      },
    );
  }
}
