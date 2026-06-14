
import 'package:a2zlibrary/model/Lesson.dart';
import 'package:a2zlibrary/model/Subject.dart';
import 'package:a2zlibrary/modules/chemistry/chemistry_screen.dart';
import 'package:a2zlibrary/modules/home/home_screen.dart';
import 'package:a2zlibrary/modules/math/math_screen.dart';
import 'package:a2zlibrary/modules/my_library/MyMajors.dart';
import 'package:a2zlibrary/modules/my_library/lectures_screen.dart';
import 'package:a2zlibrary/modules/physic/physic_screen.dart';
import 'package:a2zlibrary/modules/science/science_screen.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/network/remote/dio_helper.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:a2zlibrary/model/data_model.dart';
import 'package:a2zlibrary/model/user_model.dart';
// import 'package:a2zlibrary/modules/chemistry/chemistry_screen.dart';
// import 'package:a2zlibrary/modules/home/home_screen.dart';
// import 'package:a2zlibrary/modules/math/math_screen.dart';
// import 'package:a2zlibrary/modules/my_library/my_library_screen.dart';
// import 'package:a2zlibrary/modules/order/order_screen.dart';
// import 'package:a2zlibrary/modules/physic/physic_screen.dart';
// import 'package:a2zlibrary/modules/science/science_screen.dart';
import 'package:a2zlibrary/modules/settings/settings_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/components/constants.dart';
import 'package:a2zlibrary/shared/style/icon_broken.dart';

import '../../service/download.dart';

enum FileType { theoretical, practical }

class AppCubit extends Cubit<AppState> {
  AppCubit() : super(AppInitialState());


  static AppCubit get(context) => BlocProvider.of(context);


  UserModel? userModel;
  void getUserData() async {

    emit(AppGetUserDataLoadingState());
    DioHelper.postData(url: 'profile', data: {
      'token': CacheHelper.getData(key: 'token'),
    }).then((value) {
print(value);
      if (value == null) {
        emit(AppGetUserDataErrorState("error"
        ));
        return;
      }
      if (value.statusCode != 200) {
        if (kDebugMode) {


        }
        emit(AppGetUserDataErrorState(""));
        return;
      }
if(value.statusCode==200){
      userModel = UserModel.fromJson(value.data);
      getPoint(userModel!.point);
      getAdmin(userModel!.type);
      emit(AppGetUserDataSuccessState());}
    }).catchError((error, stacktrace) {
      if (kDebugMode) {
        print("error: $error\nstacktrace: $stacktrace,\n");
      }
      emit(AppGetUserDataErrorState(error.toString()));
    });






  }

  List<UserModel>? usersData;
  void getUsersData() async {
    // emit(AppGetUsersDataLoadingState());
    // await firestore.collection("users").doc().get().then((value) {
    //   value.data()?.forEach((key, value) {
    //     print("key");
    //     print(key);
    //     print("value");
    //     print(value);
    //     emit(AppGetUsersDataSuccessState());
    //   });
    // }).catchError((error) {
    //   print(error.toString());
    //   emit(AppGetUsersDataErrorState(error.toString()));
    // });
  }

  int currentIndex = 0;

  List<bool> isChapterExpanded = [
    false,
    false,
    false,
    false,
  ];
  void changeExpanded(int index) {
    isChapterExpanded[index] = !isChapterExpanded[index];
    emit(ChangeExpandedState());
  }

  Future<void> updateOrder({
    String? message,
    String? name,
    bool isAdd = true,
    int? index,
  }) async {
    if (isAdd) {
      Messages newMessage = Messages(
        replay: "",
        message: "$message",
        name: "$name",
        state: false,
        isFailed: false,
        createdAt: DateTime.now(),
      );
      Map<String, dynamic> newMessageMap = newMessage.toMap();
   //   userModel?.messages.add(newMessage);
      // await firestore.collection('users').doc(uID).update({
      //   "messages": FieldValue.arrayUnion([newMessageMap]),
      // }).then((value) {
      //   print("=============NewOrderDoneState==============");
      //   getPoint();
      //   emit(NewOrderSuccessState());
      // }).catchError((error) {
      //   print("=============NewOrderErrorState==============");
      //   print(error);
      //   print("$error");
      //   emit(NewOrderErrorState());
      // });
    } else {
      Map<String, dynamic>? messageMap;
      // if (userModel!.messages.isNotEmpty &&
      //     index! < userModel!.messages.length) {
      //   messageMap = userModel?.messages[index].toMap();
      //
      //   userModel?.messages.removeAt(index);
      // }

      // await firestore.collection('users').doc(uID).update({
      //   "messages": FieldValue.arrayRemove([messageMap]),
      // }).then((value) {
      //   getPoint();
      //   emit(NewOrderSuccessState());
      // }).catchError((error) {
      //   print(error);
      //   emit(NewOrderErrorState());
      // });
    }
  }

  List<String> lectureUrls = [];

  List<Messages>? messages = [];
  String? userPoint;
  Future<void> getPoint(balance) async {

    userPoint=balance;

    // await firestore.collection('users').doc(uID).snapshots().listen((event) {
    //   userModel = UserModel.fromJson(event.data());
     //  userPoint = event.data()?['point'];


    // });
  }

  Future<void> getMessages() async {
    // await firestore.collection('users').doc(uID).snapshots().listen((event) {
    //   messages = List<Messages>.from(
    //       (event.data()?['messages'] as List<dynamic>?)
    //               ?.map((item) => item != null ? Messages.fromJson(item) : null)
    //               .toList() ??
    //           []);
    //
    //   emit(AppGetUserDataSuccessState());
    // });
  }

  List<Widget> navBarScreen = [
     const HomeScreen(),
    MyMajors(),

   //  const MyLibraryScreen(),
    const SettingScreen(),

   // const OrderScreen()
  ];

  List<Widget> specializationScreen = [
    const MathScreen(),
    const ScienceScreen(),
     const PhysicScreen(),
    const ChemistryScreen(),
  ];

  List<GButton> navBarItem = const [
    GButton(
      icon: IconBroken.Document,
      text: 'المكتبة',
    ),
    GButton(
      icon: IconBroken.Paper_Download,
      text: 'مكتبتي',
    ),
    GButton(
      icon: IconBroken.Setting,
      text: 'الاعدادات',
    ),

  ];

  void changeCurrentIndex({required int index}) {
    currentIndex = index;
    emit(ChangeBottomNavState());
  }

  List<String> specializationNames = ["رياضيات", "علوم", "فيزياء", "كيمياء"];
  dynamic specializationName;
  List<String> seasonNames = ['الفصل الاول', 'الفصل الثاني'];
  dynamic seasonName;
  dynamic subjectName;
  List<String> yearNumbers = [
    'السنة الاولى',
    'السنة الثانية',
    'السنة الثالثة',
    'السنة الرابعة',
  ];
  List<SubjectModel> subjectNames = [];
  dynamic yearNumber;
  List<Subject> subjectsData = [];

  Future<void> getSubjectsData({
    required int specialization,
    required int season,
    required int year,
  }) async {
    try {
      emit(AppGetSubjectsDataLoadingState());
      subjectsData = [];
      subjectNames = [];
      specializationName = specializationNames[specialization];
      yearNumber = yearNumbers[year];
      seasonName = seasonNames[season];


      DioHelper.postData(url: 'getSubject', data: {
        'token': CacheHelper.getData(key: 'token'),
        'year':yearNumber,
        "session":seasonName,
        "collage":specializationName

      }).then((value) {


        if(value.statusCode==200){

          List<dynamic> dataList = value.data; // Assuming response.data is a list of users
          subjectNames = dataList.map((item) => SubjectModel.fromJson(item)).toList();
          emit(AppGetSubjectsDataSuccessState());




        }
      }).catchError((error, stacktrace) {
        if (kDebugMode) {
          print("error: $error\nstacktrace: $stacktrace,\n");
        }
        showToast(message: '$error', state: ToastStates.ERROR);
      });




      // FirebaseStorage storage = FirebaseStorage.instance;
      // Reference ref =
      //     storage.ref().child("$specializationName/$yearNumber/$seasonName");
      // ListResult result = await ref.listAll();
      // result.prefixes.forEach((Reference folderRef) {
      //   String folderName = folderRef.fullPath.split('/').last;
      //   subjectNames.add(folderName);
      // });

    } catch (error) {
      print('حدث خطأ أثناء استرجاع المواد: $error');
      emit(AppGetSubjectsDataErrorState(error.toString()));
    }
  }

  // final FirebaseStorage storage = FirebaseStorage.instance;
  //
  // List<Reference> practicalFilesPath = [];
  // List<Reference> theoreticalFilesPath = [];
  List<String> practicalNames = [];
  List<String> theoreticalNames = [];
  List<Lesson> practicalUrls = [];
  List<Lesson> theoreticalUrls = [];

  Future<void> getFileNames({
    required String specializationName,
    required String yearName,
    required String seasonName,
    required String subjectName,
  }) async
  {
    practicalNames.clear();
    theoreticalNames.clear();
    practicalUrls.clear();
    theoreticalUrls.clear();
    // theoreticalFilesPath.clear();
    // practicalFilesPath.clear();

    emit(AppGetLectureDataLoadingState());

    await fetchFiles(
      type: FileType.practical,
      specializationName: specializationName,
      yearName: yearName,
      seasonName: seasonName,
      subjectName: subjectName,
    );

  }
List<Lesson> lessons=[];
  bool? fetchFilesState;
  Future<bool?> fetchFiles({
    required FileType type,
    required String specializationName,
    required String yearName,
    required String seasonName,
    required String subjectName,
  }) async
  {
    try {

      DioHelper.postData(url: 'getLesson', data: {
        'token': CacheHelper.getData(key: 'token'),
        'year':yearNumber,
        "session":seasonName,
        "name":subjectName,
        "collage":specializationName

      }).then((value) {

print(value);
if (value.statusCode == 200) {
  List<dynamic> dataList = value.data;

  lessons = dataList.map((item) => Lesson.fromJson(item)).toList();

  fetchFilesState = true;

  practicalNames.clear();
  theoreticalNames.clear();
  practicalUrls.clear();
  theoreticalUrls.clear();

  emit(AppGetLectureDataSuccessState());

  for (var data in lessons) {
    String lectureName;

    if (data.label != null &&
        data.label.toString().trim().isNotEmpty) {
      lectureName = data.label.toString();
    } else {
      lectureName = extractCodeFromPath(data.file);
    }

    if (data.type == "عملي") {
      practicalNames.add(lectureName);
      practicalUrls.add(data);
    } else {
      theoreticalNames.add(lectureName);
      theoreticalUrls.add(data);
    }
  }

  print("Practical: $practicalNames");
  print("Theoretical: $theoreticalNames");

  emit(AppGetLectureDataSuccessState());
}
      }).catchError((error, stacktrace) {
        if (kDebugMode) {
          print("error: $error\nstacktrace: $stacktrace,\n");
        }
        showToast(message: '$error', state: ToastStates.ERROR);
      });







      // Reference ref = storage.ref().child(
      //       "$specializationName/$yearName/$seasonName/$subjectName",
      //     );
      //
      // ListResult result = await ref.listAll();
      // List<Reference> filesPath =
      //     type == FileType.theoretical ? result.items : result.items;
      //
      // for (Reference reference in filesPath) {
      //   String fileName = reference.name;
      //   String fileUrl = await reference.getDownloadURL();
      //
      //   if (!fileName.contains("عملي")) {
      //     theoreticalNames.add(fileName);
      //     theoreticalUrls.add(fileUrl);
      //   } else {
      //     practicalNames.add(fileName);
      //     practicalUrls.add(fileUrl);
      //   }
      // }
      //

    } catch (e) {
      fetchFilesState = false;
      print("Error fetching files: $e");
      return fetchFilesState;
    }
  }

  Future<void> deleteFile(String id) async {
    emit(AppDeleteLectureLoadingState());
    try {
      DioHelper.postData(url: '/delete/lesson', data: {
        'token': CacheHelper.getData(key: 'token'),
     'id':id

      }).then((value) {


        if(value.statusCode==200){


          showToast(message: 'تم الحذف بنجاح', state: ToastStates.SUCCESS);




        }
      }).catchError((error, stacktrace) {
        if (kDebugMode) {
          print("error: $error\nstacktrace: $stacktrace,\n");
        }
        showToast(message: '$error', state: ToastStates.ERROR);
      });



    } catch (e) {
      showToast(message: e.toString(), state: ToastStates.ERROR);
      emit(AppDeleteLectureErrorState());
    }
  }

  bool isBottomSheetShown = false;
  void changeBottomSheetState({
    required bool isShow,
  }) {
    isBottomSheetShown = isShow;

    emit(AppChangeBottomSheetState());
  }

  List<String>? specialization;
  List<String>? year;
  List<String>? season;
  List<String>? subject;
  List<String>? typeList;
  List<String>? urlList;
  String? type;
  Specialization? lectureModel;
  Future<void> changePoint({
    required url,
    required int index,
    required bool isPractical,
  }) async {

    DioHelper.postData(url: '/order', data: {
      'token': CacheHelper.getData(key: 'token'),
      'id':url

    }).then((value) {


      if(value.statusCode==200){


        showToast(message: 'تم الاضافة بنجاح ', state: ToastStates.SUCCESS);
        getUserData();

        emit(ChangePointSuccessState());


      }
    }).catchError((error, stacktrace) {
      if (kDebugMode) {
        print("error: $error\nstacktrace: $stacktrace,\n");
      }
      showToast(message: '$error', state: ToastStates.ERROR);
    });





    // if (isPractical) {
    //   type = "عملي";
    // } else {
    //   type = "نظري";
    // }
    // lectureUrls.add(url);
    //
    // addLectureLink(
    //     specialization: specializationName,
    //     year: yearNumber,
    //     season: seasonName,
    //     subject: subjectNames[index],
    //     type: type,
    //     link: url);
    // await firestore.collection('users').doc(uID).update({
    //   "point": userPoint! - 1,
    // }).then(
    //   (value) {
    //     userModel!.lecture.add(lectureModel!);
    //     getUserData();
    //
    //     emit(ChangePointSuccessState());
    //   },
    // ).catchError((error) {
    //   print(error);
    //   emit(ChangePointErrorState());
    // });
  }

  bool isAdmin = false;
  Future<void> getAdmin(type) async {

    if(type=='admin'){

      isAdmin=true;
      emit(AppGetAdminsSuccessState());
    }
    else{

      isAdmin=false;
      emit(AppGetAdminsSuccessState());

    }

    // await firestore.collection("admin").doc(uID).get().then((value) {
    //   isAdmin = value.data() != null ? value.data()!["isAdmin"] : false;
    //
    //   emit(AppGetAdminsSuccessState());
    //   print(isAdmin);
    // }).catchError((error) {
    //   print(error.toString());
    //   emit(AppGetAdminsErrorState(error.toString()));
    // });
  }

  List<dynamic>? lecture;
  Future<void> addLectureLink({
    required String? specialization,
    required String? year,
    required String? season,
    required String? subject,
    required String? type,
    required String? link,
  }) async {
    // // الحصول على مرجع لوثيقة المستخدم
    // DocumentReference userDocRef = firestore.collection('users').doc(uID);
    //
    // try {
    //   // جلب بيانات المستخدم
    //   DocumentSnapshot userSnapshot = await userDocRef.get();
    //
    //   if (userSnapshot.exists) {
    //     Map<String, dynamic>? userData =
    //         userSnapshot.data() as Map<String, dynamic>?;
    //
    //     // التأكد من وجود الاختصاص
    //     lecture = userData?['lecture'];
    //     bool specializationExists = false;
    //     int specializationIndex = -1;
    //     for (int i = 0; i < lecture!.length; i++) {
    //       Map<String, dynamic>? specializationData = lecture![i];
    //       if (specializationData?['specializationName'] == specialization) {
    //         specializationExists = true;
    //         specializationIndex = i;
    //         break;
    //       }
    //     }
    //
    //     // إضافة الاختصاص إذا لم يكن موجودًا
    //     if (!specializationExists) {
    //       Map<String, dynamic> newSpecialization = {
    //         'specializationName': specialization,
    //         'year': [
    //           {
    //             'yearNumber': year,
    //             'season': [
    //               {
    //                 'seasonNumber': season,
    //                 'subject': [
    //                   {
    //                     'subjectType': [
    //                       {
    //                         'typeName': type,
    //                         'urls': [link],
    //                       },
    //                     ],
    //                     'subjectName': subject,
    //                   },
    //                 ],
    //               },
    //             ],
    //           },
    //         ],
    //       };
    //       lecture!.add(newSpecialization);
    //     } else {
    //       // التأكد من عدم تكرار السنة
    //       List<dynamic> years = lecture![specializationIndex]['year'];
    //       bool yearExists = false;
    //       int yearIndex = -1;
    //       for (int i = 0; i < years.length; i++) {
    //         Map<String, dynamic>? yearData = years[i];
    //         if (yearData?['yearNumber'] == year) {
    //           yearExists = true;
    //           yearIndex = i;
    //           break;
    //         }
    //       }
    //
    //       // إضافة السنة إذا لم تكن موجودة
    //       if (!yearExists) {
    //         Map<String, dynamic> newYear = {
    //           'yearNumber': year,
    //           'season': [
    //             {
    //               'seasonNumber': season,
    //               'subject': [
    //                 {
    //                   'subjectType': [
    //                     {
    //                       'typeName': type,
    //                       'urls': [link],
    //                     },
    //                   ],
    //                   'subjectName': subject,
    //                 },
    //               ],
    //             },
    //           ],
    //         };
    //         years.add(newYear);
    //       } else {
    //         // التأكد من عدم تكرار الفصل
    //         List<dynamic> seasons = years[yearIndex]['season'];
    //         bool seasonExists = false;
    //         int seasonIndex = -1;
    //         for (int i = 0; i < seasons.length; i++) {
    //           Map<String, dynamic>? seasonData = seasons[i];
    //           if (seasonData?['seasonNumber'] == season) {
    //             seasonExists = true;
    //             seasonIndex = i;
    //             break;
    //           }
    //         }
    //
    //         // إضافة الفصل إذا لم يكن موجودًا
    //         if (!seasonExists) {
    //           Map<String, dynamic> newSeason = {
    //             'seasonNumber': season,
    //             'subject': [
    //               {
    //                 'subjectType': [
    //                   {
    //                     'typeName': type,
    //                     'urls': [link],
    //                   },
    //                 ],
    //                 'subjectName': subject,
    //               },
    //             ],
    //           };
    //           seasons.add(newSeason);
    //         } else {
    //           // التأكد من عدم تكرار المادة
    //           List<dynamic> subjects = seasons[seasonIndex]['subject'];
    //           bool subjectExists = false;
    //           int subjectIndex = -1;
    //           for (int i = 0; i < subjects.length; i++) {
    //             Map<String, dynamic>? subjectData = subjects[i];
    //             if (subjectData?['subjectName'] == subject) {
    //               subjectExists = true;
    //               subjectIndex = i;
    //               break;
    //             }
    //           }
    //
    //           // إضافة المادة إذا لم تكن موجودة
    //           if (!subjectExists) {
    //             Map<String, dynamic> newSubject = {
    //               'subjectType': [
    //                 {
    //                   'typeName': type,
    //                   'urls': [link],
    //                 },
    //               ],
    //               'subjectName': subject,
    //             };
    //             subjects.add(newSubject);
    //           } else {
    //             // التأكد من عدم تكرار النوع
    //             List<dynamic> types = subjects[subjectIndex]['subjectType'];
    //             bool typeExists = false;
    //             int typeIndex = -1;
    //             for (int i = 0; i < types.length; i++) {
    //               Map<String, dynamic>? typeData = types[i];
    //               if (typeData?['typeName'] == type) {
    //                 typeExists = true;
    //                 typeIndex = i;
    //                 break;
    //               }
    //             }
    //
    //             // إضافة النوع إذا لم يكن موجودًا
    //             if (!typeExists) {
    //               Map<String, dynamic> newType = {
    //                 'typeName': type,
    //                 'urls': [link],
    //               };
    //                types.add(newType);
    //             } else {
    //               // التأكد من عدم تكرار الرابط
    //               List<dynamic> urls = types[typeIndex]['urls'];
    //               bool linkExists = false;
    //               for (int i = 0; i < urls.length; i++) {
    //                 if (urls[i] == link) {
    //                   linkExists = true;
    //                   break;
    //                 }
    //               }
    //
    //               // إضافة الرابط إذا لم يكن موجودًا
    //               if (!linkExists) {
    //                 urls.add(link);
    //               } else {
    //                 // الرابط موجود بالفعل
    //                 print('الرابط موجود بالفعل');
    //                 return;
    //               }
    //             }
    //           }
    //         }
    //       }
    //     }
    //
    //     // تحديث بيانات المستخدم في Firebase
    //     await userDocRef.update({'lecture': lecture});
    //     print('تمت إضافة الرابط بنجاح');
    //   } else {
    //     // المستخدم غير موجود في قاعدة البيانات
    //     print('المستخدم غير موجود');
    //   }
    // } catch (e) {
    //   print('حدث خطأ أثناء إضافة الرابط: $e');
    // }
  }

  void updateUrls(UserModel? userModel) {
    // for (var specialization in userModel!.lecture) {
    //   for (var year in specialization.year) {
    //     for (var season in year.season) {
    //       for (var subject in season.subject) {
    //         for (var subjectType in subject.subjectType) {
    //           for (var url in subjectType.urls) {
    //             if (!lectureUrls.contains(url)) {
    //               lectureUrls.add(url);
    //             }
    //           }
    //         }
    //       }
    //     }
    //   }
    // }
  }
}
