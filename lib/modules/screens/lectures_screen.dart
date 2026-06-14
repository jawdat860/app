import 'package:a2zlibrary/shared/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:a2zlibrary/modules/screens/pdf_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/style/colors.dart';

import '../../service/download.dart';

class LecturesScreen extends StatelessWidget {
  final int subjectIndex;

  LecturesScreen({Key? key, required this.subjectIndex}) : super(key: key);

  addToOffline(String majorName, String yearName, String subject,
      String semester, lectureTitle, lectureType, lectureUrl) async {
    // 1. تأكد من التخصص
    await DatabaseHelper.instance.insertMajorIfNotExists(majorName);

// 2. جبنا ID التخصص
    final db = await DatabaseHelper.instance.database;
    final major =
        await db.query('majors', where: 'name = ?', whereArgs: [majorName]);
    final majorId = major.first['id'] as int;

// 3. تأكد من وجود سنة
    await DatabaseHelper.instance.insertYearIfNotExists(yearName, majorId);

// 4. جبنا ID السنة
    final year = await db.query('years',
        where: 'name = ? AND major_id = ?', whereArgs: [yearName, majorId]);
    final yearId = year.first['id'] as int;

// 5. أضف مادة للسنة ضمن التخصص
    await DatabaseHelper.instance
        .insertSubjectIfNotExists(subject, yearId, semester);
    final subjectRow = await db.query('subjects',
        where: 'name = ? AND year_id = ?', whereArgs: [subject, yearId]);
    final subjectId = subjectRow.first['id'] as int;

    // 4. نزل الملف وشفره وارجع المسار
    final encryptedPath =
        await downloadAndEncryptFileWithDio(lectureUrl, '${lectureTitle}');

    // 5. أضف المحاضرة إذا غير موجودة
    await DatabaseHelper.instance.insertLectureIfNotExists(
      subjectId: subjectId,
      title: lectureTitle,
      type: lectureType,
      semester: semester,
      encryptedPath: encryptedPath,
    );
  }

  @override
  Widget build(BuildContext context) {
    var scaffoldKey = GlobalKey<ScaffoldState>();
    var cubit = AppCubit.get(context);

    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {
        // TODO: Implement listener
      },
      builder: (context, state) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
            key: scaffoldKey,
            appBar: AppBar(),
            body: myCondition(
              condition: State is! AppGetLectureDataLoadingState,
              builder: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "نظري:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Color(0xff0A3982),
                        ),
                      ),
                      const SizedBox(height: 10),
                      mySeparator(),
                      const SizedBox(height: 10),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) => itemBuilder(
                          isAdmin: cubit.isAdmin,
                          deletePressed: () {
                            scaffoldKey.currentState!
                                .showBottomSheet((context) {
                                  return Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          25,
                                        ),
                                        color: defaultColor,
                                      ),
                                      padding: const EdgeInsets.all(20.0),
                                      child: Form(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Text(
                                              "هل تريد حذف المحاضرة",
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: defaultTextButton(
                                                    data: "الغاء",
                                                    weight: FontWeight.bold,
                                                    color: Colors.white,
                                                    function: () {
                                                      Navigator.of(
                                                        context,
                                                      ).pop();
                                                      cubit
                                                          .changeBottomSheetState(
                                                        isShow: false,
                                                      );
                                                    },
                                                  ),
                                                ),
                                                Expanded(
                                                  child: defaultTextButton(
                                                    data: "تأكيد",
                                                    weight: FontWeight.bold,
                                                    color: Colors.white,
                                                    function: () {
                                                      if (state
                                                          is AppDeleteLectureLoadingState) {
                                                        showToast(
                                                          message:
                                                              "الرجاء الانتظار",
                                                          state: ToastStates
                                                              .WARNING,
                                                        );
                                                      } else {
                                                        cubit
                                                            .deleteFile(
                                                          cubit
                                                              .theoreticalUrls[
                                                                  index]
                                                              .id
                                                              .toString(),
                                                        )
                                                            .then((value) {
                                                          cubit.theoreticalNames
                                                              .removeAt(
                                                            index,
                                                          );
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                        });
                                                      }
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }, elevation: 20.0)
                                .closed
                                .then((value) {
                                  cubit.changeBottomSheetState(
                                    isShow: false,
                                  );
                                });

                            cubit.changeBottomSheetState(isShow: true);
                          },
                          context: context,
                          name: cubit.theoreticalNames[index],
                          onTap: () {
                            String url = cubit.theoreticalUrls[index].file;
                            String id =
                                cubit.theoreticalUrls[index].id.toString();

                            if (cubit.lessons[index].isbuy == false) {
                              if (cubit.lectureUrls.contains(url)) {
                                cubit
                                    .addLectureLink(
                                  link: url,
                                  subject:
                                      cubit.subjectNames[subjectIndex].name,
                                  season: cubit.seasonName,
                                  specialization: cubit.specializationName,
                                  type: "نظري",
                                  year: cubit.yearNumber,
                                )
                                    .then((value) {
                                  navigateTo(
                                    context: context,
                                    widget: PdfScreen(
                                      lectureIndex: url,
                                      isPractical: false,
                                    ),
                                  );
                                  print("المحاضرة موجودة");
                                });
                              } else {
                                if (cubit.userPoint != null &&
                                    int.parse(cubit.userPoint!) > 0) {
                                  scaffoldKey.currentState!
                                      .showBottomSheet((context) {
                                        return Padding(
                                          padding: const EdgeInsets.all(
                                            10.0,
                                          ),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(25),
                                              color: defaultColor,
                                            ),
                                            padding: const EdgeInsets.all(
                                              20.0,
                                            ),
                                            child: Form(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Text(
                                                    "تأكيد الشراء",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child:
                                                            defaultTextButton(
                                                          data: "الغاء",
                                                          weight:
                                                              FontWeight.bold,
                                                          color: Colors.white,
                                                          function: () {
                                                            Navigator.of(
                                                              context,
                                                            ).pop();
                                                            cubit
                                                                .changeBottomSheetState(
                                                              isShow: false,
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child:
                                                            defaultTextButton(
                                                          data: "تأكيد",
                                                          weight:
                                                              FontWeight.bold,
                                                          color: Colors.white,
                                                          function: () {
                                                            addToOffline(
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .collage_id,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .year,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .name,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .session,
                                                                cubit.theoreticalNames[
                                                                    index],
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .type,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .file);

                                                            cubit
                                                                .changePoint(
                                                              url: id,
                                                              index:
                                                                  subjectIndex,
                                                              isPractical:
                                                                  false,
                                                            )
                                                                .then((
                                                              value,
                                                            ) {
                                                              print(
                                                                cubit
                                                                    .lectureUrls,
                                                              );
                                                              cubit
                                                                  .changeBottomSheetState(
                                                                isShow: false,
                                                              );
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                              navigateTo(
                                                                context:
                                                                    context,
                                                                widget:
                                                                    PdfScreen(
                                                                  lectureIndex:
                                                                      url,
                                                                  isPractical:
                                                                      false,
                                                                ),
                                                              );
                                                              print(
                                                                cubit
                                                                    .lectureUrls,
                                                              );
                                                              showToast(
                                                                message:
                                                                    "تم شراء المحاضرة",
                                                                state:
                                                                    ToastStates
                                                                        .WARNING,
                                                              );
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }, elevation: 20.0)
                                      .closed
                                      .then((value) {
                                        cubit.changeBottomSheetState(
                                          isShow: false,
                                        );
                                      });

                                  cubit.changeBottomSheetState(
                                    isShow: true,
                                  );
                                } else {
                                  showToast(
                                    message: "ليس لديك نقاط كافية",
                                    state: ToastStates.WARNING,
                                  );
                                }
                              }
                            } else {
                              addToOffline(
                                  cubit.lessons[index].collage_id,
                                  cubit.lessons[index].year,
                                  cubit.lessons[index].name,
                                  cubit.lessons[index].session,
                                  cubit.theoreticalNames[index],
                                  cubit.lessons[index].type,
                                  cubit.lessons[index].file);

                              navigateTo(
                                context: context,
                                widget: PdfScreen(
                                  lectureIndex: url,
                                  isPractical: false,
                                ),
                              );
                            }
                          },
                        ),
                        itemCount: cubit.theoreticalNames.length,
                      ),
                      const Text(
                        "عملي:",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          color: Color(0xff0A3982),
                        ),
                      ),
                      const SizedBox(height: 10),
                      mySeparator(),
                      const SizedBox(height: 10),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) => itemBuilder(
                          context: context,
                          name: cubit.practicalNames[index],
                          isAdmin: cubit.isAdmin,
                          deletePressed: () {
                            scaffoldKey.currentState!
                                .showBottomSheet((context) {
                                  return Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(
                                          25,
                                        ),
                                        color: defaultColor,
                                      ),
                                      padding: const EdgeInsets.all(20.0),
                                      child: Form(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Text(
                                              "هل تريد حذف المحاضرة",
                                              style: TextStyle(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                              ),
                                            ),
                                            const SizedBox(height: 10),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: defaultTextButton(
                                                    data: "الغاء",
                                                    weight: FontWeight.bold,
                                                    color: Colors.white,
                                                    function: () {
                                                      Navigator.of(
                                                        context,
                                                      ).pop();
                                                      cubit
                                                          .changeBottomSheetState(
                                                        isShow: false,
                                                      );
                                                    },
                                                  ),
                                                ),
                                                Expanded(
                                                  child: defaultTextButton(
                                                    data: "تأكيد",
                                                    weight: FontWeight.bold,
                                                    color: Colors.white,
                                                    function: () {
                                                      if (state
                                                          is AppDeleteLectureLoadingState) {
                                                        showToast(
                                                          message:
                                                              "الرجاء الانتظار",
                                                          state: ToastStates
                                                              .WARNING,
                                                        );
                                                      } else {
                                                        cubit
                                                            .deleteFile(
                                                          cubit
                                                              .practicalUrls[
                                                                  index]
                                                              .id
                                                              .toString(),
                                                        )
                                                            .then((value) {
                                                          cubit.practicalNames
                                                              .removeAt(
                                                            index,
                                                          );
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                        });
                                                      }
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }, elevation: 20.0)
                                .closed
                                .then((value) {
                                  cubit.changeBottomSheetState(
                                    isShow: false,
                                  );
                                });

                            cubit.changeBottomSheetState(isShow: true);
                          },
                          onTap: () {
                            String url = cubit.practicalUrls[index].file;
                            String id =
                                cubit.practicalUrls[index].id.toString();
                            if (cubit.lessons[index].isbuy == false) {
                              if (cubit.lectureUrls.contains(url)) {
                                cubit
                                    .addLectureLink(
                                  link: url,
                                  subject:
                                      cubit.subjectNames[subjectIndex].name,
                                  season: cubit.seasonName,
                                  specialization: cubit.specializationName,
                                  type: "عملي",
                                  year: cubit.yearNumber,
                                )
                                    .then((value) {
                                  navigateTo(
                                    context: context,
                                    widget: PdfScreen(
                                      lectureIndex: url,
                                      isPractical: true,
                                    ),
                                  );
                                  print("المحاضرة موجودة");
                                });
                              } else {
                                if (cubit.userPoint != null &&
                                    int.parse(cubit.userPoint!) > 0) {
                                  scaffoldKey.currentState!
                                      .showBottomSheet((context) {
                                        return Padding(
                                          padding: const EdgeInsets.all(
                                            10.0,
                                          ),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(25),
                                              color: defaultColor,
                                            ),
                                            padding: const EdgeInsets.all(
                                              20.0,
                                            ),
                                            child: Form(
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Text(
                                                    "تأكيد الشراء",
                                                    style: TextStyle(
                                                      fontSize: 18,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  Row(
                                                    children: [
                                                      Expanded(
                                                        child:
                                                            defaultTextButton(
                                                          data: "الغاء",
                                                          weight:
                                                              FontWeight.bold,
                                                          color: Colors.white,
                                                          function: () {
                                                            Navigator.of(
                                                              context,
                                                            ).pop();
                                                            cubit
                                                                .changeBottomSheetState(
                                                              isShow: false,
                                                            );
                                                          },
                                                        ),
                                                      ),
                                                      Expanded(
                                                        child:
                                                            defaultTextButton(
                                                          data: "تأكيد",
                                                          weight:
                                                              FontWeight.bold,
                                                          color: Colors.white,
                                                          function: () {
                                                            addToOffline(
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .collage_id,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .year,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .name,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .session,
                                                                cubit.practicalUrls[
                                                                    index],
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .type,
                                                                cubit
                                                                    .lessons[
                                                                        index]
                                                                    .file);

                                                            cubit
                                                                .changePoint(
                                                              url: id,
                                                              index:
                                                                  subjectIndex,
                                                              isPractical: true,
                                                            )
                                                                .then((
                                                              value,
                                                            ) {
                                                              print(
                                                                cubit
                                                                    .lectureUrls,
                                                              );
                                                              cubit
                                                                  .changeBottomSheetState(
                                                                isShow: false,
                                                              );
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                              navigateTo(
                                                                context:
                                                                    context,
                                                                widget:
                                                                    PdfScreen(
                                                                  lectureIndex:
                                                                      url,
                                                                  isPractical:
                                                                      true,
                                                                ),
                                                              );
                                                              print(
                                                                cubit
                                                                    .lectureUrls,
                                                              );
                                                              showToast(
                                                                message:
                                                                    "تم شراء المحاضرة",
                                                                state:
                                                                    ToastStates
                                                                        .WARNING,
                                                              );
                                                            });
                                                          },
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }, elevation: 20.0)
                                      .closed
                                      .then((value) {
                                        cubit.changeBottomSheetState(
                                          isShow: false,
                                        );
                                      });

                                  cubit.changeBottomSheetState(
                                    isShow: true,
                                  );
                                } else {
                                  showToast(
                                    message: "ليس لديك نقاط كافية",
                                    state: ToastStates.WARNING,
                                  );
                                }
                              }
                            } else {
                              addToOffline(
                                  cubit.lessons[index].collage_id,
                                  cubit.lessons[index].year,
                                  cubit.lessons[index].name,
                                  cubit.lessons[index].session,
                                  cubit.practicalUrls[index],
                                  cubit.lessons[index].type,
                                  cubit.lessons[index].file);

                              navigateTo(
                                context: context,
                                widget: PdfScreen(
                                  lectureIndex: url,
                                  isPractical: false,
                                ),
                              );
                            }
                          },
                        ),
                        itemCount: cubit.practicalNames.length,
                      ),
                    ],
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
