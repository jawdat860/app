import 'dart:io';
import 'package:a2zlibrary/modules/admins/screen/admin_users.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/network/remote/dio_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:a2zlibrary/model/user_model.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_state.dart';
import 'package:a2zlibrary/modules/admins/screen/add_screen.dart';
import 'package:a2zlibrary/modules/admins/screen/order_admin_screen.dart';
import 'package:a2zlibrary/modules/admins/screen/upload_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/components/constants.dart';
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;
class AdminCubit extends Cubit<AdminState> {
  AdminCubit() : super(AdminCubitInitialState());
  static AdminCubit get(context) => BlocProvider.of(context);
  //final FirebaseFirestore firestore = FirebaseFirestore.instance;
  int currentIndex = 0;
  void changeCurrentIndex({required int index}) {
    currentIndex = index;
    emit(ChangeAdminBottomNavState());
  }

  int currentNavIndex = 0;
  void changeCurrentNavIndex({required int index}) {
    if (index == 0) {
      userListMessagesView = userWaitMessages;
    }
    if (index == 1) {
      userListMessagesView = userDoneMessages;
    }
    if (index == 2) {
      userListMessagesView = userFailedMessages;
    }
    currentNavIndex = index;
    emit(ChangeAdminBottomNavState());
  }

  List<Widget> navBarScreen = [
    const AddScreen(),
    const UploadScreen(),
    const AdminUserScreen(),
  ];
  String? userId;
  List<Messages>? messages = [];
  List<UsersMessages>? userMessages = [];
  List<Messages>? waitMessages = [];
  List<UsersMessages>? userWaitMessages = [];
  List<Messages>? doneMessages = [];
  List<UsersMessages>? userDoneMessages = [];
  List<Messages>? failedMessages = [];
  List<UsersMessages>? userFailedMessages = [];
  late List<UsersMessages>? userListMessagesView = userWaitMessages;
  void removeList() {
    userWaitMessages = [];
    waitMessages = [];
    emit(AdminCubitInitialState());
  }

  Future<void> adminGetUpdateMessages() async {
    // await firestore.collection('users').snapshots().listen((event) {
    //   waitMessages!.clear();
    //   userWaitMessages!.clear();
    //   doneMessages!.clear();
    //   userDoneMessages!.clear();
    //   userFailedMessages!.clear();
    //   failedMessages!.clear();
    //
    //   event.docs.forEach((element) {
    //     userId = element.data()["uID"] ?? '';
    //
    //     messages = List<Messages>.from((element.data()['messages']
    //                 as List<dynamic>?)
    //             ?.map((item) => item != null ? Messages.fromJson(item) : null)
    //             .toList() ??
    //         []);
    //     waitMessages = List<Messages>.from((element.data()['messages']
    //                 as List<dynamic>?)
    //             ?.map((item) => item != null ? Messages.fromJson(item) : null)
    //             .toList() ??
    //         []);
    //     doneMessages = List<Messages>.from((element.data()['messages']
    //                 as List<dynamic>?)
    //             ?.map((item) => item != null ? Messages.fromJson(item) : null)
    //             .toList() ??
    //         []);
    //     failedMessages = List<Messages>.from((element.data()['messages']
    //                 as List<dynamic>?)
    //             ?.map((item) => item != null ? Messages.fromJson(item) : null)
    //             .toList() ??
    //         []);
    //     waitMessages!
    //         .removeWhere((messageElement) => messageElement.state == true);
    //     waitMessages!
    //         .removeWhere((messageElement) => messageElement.isFailed == true);
    //     doneMessages!
    //         .removeWhere((messageElement) => messageElement.state == false);
    //     doneMessages!
    //         .removeWhere((messageElement) => messageElement.isFailed == true);
    //     failedMessages!
    //         .removeWhere((messageElement) => messageElement.isFailed == false);
    //
    //     userMessages!.add(UsersMessages.fromJson({
    //       "messagesData": messages,
    //       "userId": userId,
    //     }));
    //     userWaitMessages!.add(UsersMessages.fromJson({
    //       "messagesData": waitMessages,
    //       "userId": userId,
    //     }));
    //     userDoneMessages!.add(UsersMessages.fromJson({
    //       "messagesData": doneMessages,
    //       "userId": userId,
    //     }));
    //     userFailedMessages!.add(UsersMessages.fromJson({
    //       "messagesData": failedMessages,
    //       "userId": userId,
    //     }));
    //
    //     emit(AppAdminGetUpdateMessagesSuccessState());
    //   });
    // });
  }






  final TextEditingController lectureNameController =
  TextEditingController();


















  List<Messages>? updateMessage;
  Future<void> updateState(
      {required String userId,
      bool? newState,
      required int index,
      bool? isFailed,
      String? reply}) async {
    String thisMessage = "";
    DateTime thisDate = DateTime.now();

    userWaitMessages!.forEach((element) {
      if (element.userId == userId) {
        thisMessage = element.messagesData[index].message;
        thisDate = element.messagesData[index].createdAt;
      }
    });

    // await firestore.collection("users").doc(userId).get().then((value) {
    //   updateMessage = List<Messages>.from(
    //       (value.data()!['messages'] as List<dynamic>?)
    //               ?.map((item) => item != null ? Messages.fromJson(item) : null)
    //               .toList() ??
    //           []);
    //   updateMessage!.forEach((element) {
    //     if (element.message == thisMessage && element.createdAt == thisDate) {
    //       if (newState == true) {
    //         element.state = true;
    //       }
    //       if (isFailed == true) {
    //         element.isFailed = true;
    //         element.replay = reply ?? "";
    //       }
    //     }
    //     firestore.collection("users").doc(userId).update(
    //         {"messages": updateMessage!.map((msg) => msg.toMap()).toList()});
    //     emit(AppAdminGetUpdateMessagesSuccessState());
    //   });
    // }).catchError((error) {});
  }

  List<bool> isItemExpanded = [];

  void changeExpandedState({
    required int index,
  }) {
    isItemExpanded[index] = !isItemExpanded[index];

    emit(AppAdminChangeExpandedState());
  }

  List<String> specializationNames = ["رياضيات", "علوم", "فيزياء", "كيمياء"];
  List<String> seasonNames = ['الفصل الاول', 'الفصل الثاني'];

  List<String> yearNumbers = [
    'السنة الاولى',
    'السنة الثانية',
    'السنة الثالثة',
    'السنة الرابعة',
  ];
  List<String> typeNames = [
    'عملي',
    'نظري',
  ];

  String? specializationOption;

  void changeSpecializationOptionState({
    required String? newValue,
  }) {
    subjectOption = null;
    specializationOption = newValue;

    emit(AppAdminChangeDropdownButtonStateState());
  }

  String? yearOption;

  void changeYearOptionState({
    required String? newValue,
  }) {
    yearOption = newValue;
    subjectOption = null;
    emit(AppAdminChangeDropdownButtonStateState());
  }

  String? seasonOption;
  List<String> subjectList = [];
  void changeSeasonOptionState({
    required String? newValue,
  }) {
    seasonOption = newValue;
    subjectOption = null;
    emit(AppAdminChangeDropdownButtonStateState());
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الاول') {
      subjectList = physicsYear1Season1;
      print("object");
    }
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = physicsYear1Season2;
      print("===================");
    }
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الاول') {
      subjectList = physicsYear2Season1;
    }
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = physicsYear2Season2;
    }
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الاول') {
      subjectList = physicsYear3Season1;
    }
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = physicsYear3Season2;
    }
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الاول') {
      subjectList = physicsYear4Season1;
    }
    if (specializationOption == "فيزياء" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = physicsYear4Season2;
    }
// =====================================================
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الاول') {
      subjectList = chemistryYear1Season1;
    }
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = chemistryYear1Season2;
    }
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الاول') {
      subjectList = chemistryYear2Season1;
    }
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = chemistryYear2Season2;
    }
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الاول') {
      subjectList = chemistryYear3Season1;
    }
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = chemistryYear3Season2;
    }
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الاول') {
      subjectList = chemistryYear4Season1;
    }
    if (specializationOption == "كيمياء" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = chemistryYear4Season2;
    }
    // ==================================
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الاول') {
      subjectList = mathYear1Season1;
    }
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = mathYear1Season2;
    }
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الاول') {
      subjectList = mathYear2Season1;
    }
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = mathYear2Season2;
    }
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الاول') {
      subjectList = mathYear3Season1;
    }
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = mathYear3Season2;
    }
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الاول') {
      print("dfdfd");

      subjectList = mathYear4Season1;
    }
    if (specializationOption == "رياضيات" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = mathYear4Season2;
    }

    // ==================================
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الاول') {
      subjectList = scienceYear1Season1;
    }
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الاولى' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = scienceYear1Season2;
    }
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الاول') {
      subjectList = scienceYear2Season1;
    }
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الثانية' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = scienceYear2Season2;
    }
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الاول') {
      subjectList = scienceYear3Season1;
    }
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الثالثة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = scienceYear3Season2;
    }
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الاول') {
      subjectList = scienceYear4Season1;
    }
    if (specializationOption == "علوم" &&
        yearOption == 'السنة الرابعة' &&
        seasonOption == 'الفصل الثاني') {
      subjectList = scienceYear4Season2;
    }

    emit(AppAdminChangeDropdownButtonStateState());
  }

  String? subjectOption;

  void changeSubjectOptionState({
    required String? newValue,
  }) {
    subjectOption = newValue;

    emit(AppAdminChangeDropdownButtonStateState());
  }

  String? typeOption;

  void changeTypeOptionState({
    required String? newValue,
  }) {
    typeOption = newValue;

    emit(AppAdminChangeDropdownButtonStateState());
  }

  String? filePath;
  String? downloadURL;
  double? uploadProgress;
  bool downloadURLReady = false;
  String? fileName;
  Future<void> pickAndUploadPDFFile({
    required String? specializationName,
    required String? yearName,
    required String? seasonName,
    required String? subjectName,
    required String? typeName,
  }) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(

    );

    if (result != null) {

      final TextEditingController lectureNameController =
      TextEditingController();
      if (typeName == typeNames[0]) {
        fileName = "عملي ${result.files.first.name}";
      } else {
        fileName = result.files.first.name;
      }
      if (result.files.first.path != null) {
        File file = File(result.files.first.path!);

        FormData formData = FormData.fromMap({
          'token': CacheHelper.getData(key: 'token'),
          'type': typeName,

          'collage_id': specializationName,
          'session': seasonName,
          'year': yearName,
          'label':lectureNameController.text.trim(),
          'name': subjectName,
          'pdf': await MultipartFile.fromFile(
            file.path,
            filename: fileName,
            contentType: MediaType('application', 'pdf'),
          ),
        });

        DioHelper.postData(url: 'upload', data: formData,  onSendProgress: (int sent, int total) {
          double progress = sent / total;
          uploadProgress=progress;
          print("Upload progress: ${(progress * 100).toStringAsFixed(0)}%");
           emit(AppAdminPickAndUploadPDFFileLoadingState());
        }).then((value) {


          if(value.statusCode==200||value.statusCode==201){

            showToast(message: "تم رفع الملف بنجاح", state: ToastStates.SUCCESS);
                emit(AppAdminPickAndUploadPDFFileSuccessState());

          }
        }).catchError((error, stacktrace) {
          if (kDebugMode) {
            print("error: $error\nstacktrace: $stacktrace,\n");
          }
          showToast(message: '$error', state: ToastStates.ERROR);
        });




   //     filePath = result.files.first.path!;
      //  if (downloadURL!.isNotEmpty) {
      //    downloadURLReady = true;

   //     }
       print('File uploaded successfully. Download URL: $downloadURL');
     }
   }
  }

  List<dynamic>? theoryList;
  // Future<void> setSubjectsData({
  //   required String? specializationName,
  //   required String? yearName,
  //   required String? seasonName,
  //   required String? subjectName,
  // }) async {
  //   try {
  //     DocumentReference subjectReference = firestore
  //         .collection('الاختصاصات')
  //         .doc(specializationName.toString())
  //         .collection('السنوات الدراسية')
  //         .doc(yearName.toString())
  //         .collection('الفصول')
  //         .doc(seasonName.toString())
  //         .collection('المواد')
  //         .doc(subjectName.toString());

  //     DocumentSnapshot subjectSnapshot = await subjectReference.get();

  //     if (subjectSnapshot.exists) {
  //       Map<String, dynamic>? subjectData =
  //           subjectSnapshot.data() as Map<String, dynamic>?;

  //       if (subjectData != null) {
  //         if (typeOption == typeNames[0]) {
  //           List<dynamic>? theoryList = subjectData['عملي'] as List<dynamic>?;
  //           theoryList ??= [];
  //           theoryList.add(downloadURL);
  //           await subjectReference
  //               .update({'عملي': theoryList}).then((value) => fileName = null);
  //           showToast(
  //               message: "upload lecture done", state: ToastStates.SUCCESS);
  //           emit(AppAdminSetSubjectsDataSuccessState());
  //         }
  //         if (typeOption == typeNames[1]) {
  //           List<dynamic>? theoryList = subjectData['نظري'] as List<dynamic>?;
  //           theoryList ??= [];
  //           theoryList.add(downloadURL);
  //           await subjectReference
  //               .update({'نظري': theoryList}).then((value) => fileName = null);
  //           showToast(
  //               message: "upload lecture done", state: ToastStates.SUCCESS);
  //           emit(AppAdminSetSubjectsDataSuccessState());
  //         }
  //       } else {
  //         // إدراج تصريحات للتعامل مع قيمة subjectData عندما تكون `null`
  //         print('قيمة subjectData هي null');
  //         emit(AppAdminSetSubjectsDataErrorState('قيمة subjectData هي null'));
  //       }
  //     } else {
  //       // إدراج تصريحات للتعامل مع عدم وجود الوثيقة في قاعدة البيانات
  //       print('الوثيقة غير موجودة في قاعدة البيانات');
  //       emit(AppAdminSetSubjectsDataErrorState(
  //           'الوثيقة غير موجودة في قاعدة البيانات'));
  //     }

  //     downloadURL = null;
  //     // seasonOption = null;
  //     // specializationOption = null;
  //     // yearOption = null;
  //     // typeOption = null;
  //     subjectOption = null;
  //     downloadURLReady = false;
  //   } catch (error) {
  //     print('حدث خطأ أثناء اضافة المواد: $error');
  //     emit(AppAdminSetSubjectsDataErrorState(error.toString()));
  //   }
  // }
  Future<void> resetUserPoint() async {
    try {

      DioHelper.postData(url: 'resetbalance', data: {
        'token': CacheHelper.getData(key: 'token'),

      }).then((value) {
        print("33333333333333904920394302");

        print(value);
        if (value == null) {

          return;
        }
        if (value.statusCode != 200) {
          if (kDebugMode) {


          }

          return;
        }
        if(value.statusCode==200){

          showToast(message: 'تم تهيئة النقاط', state: ToastStates.SUCCESS);

        }
      }).catchError((error, stacktrace) {
        if (kDebugMode) {
          print("error: $error\nstacktrace: $stacktrace,\n");
        }
        showToast(message: '$error', state: ToastStates.ERROR);
      });






      // QuerySnapshot querySnapshot = await firestore
      //     .collection('users')
      //     .where('phone', isEqualTo: phoneNumber)
      //     .get();

      // if (querySnapshot.docs.isNotEmpty) {
      //   DocumentReference userRef = querySnapshot.docs[0].reference;
      //
      //   DocumentSnapshot documentSnapshot = await userRef.get();
      //   Map<String, dynamic> userData =
      //       documentSnapshot.data() as Map<String, dynamic>;
      //
      //   int currentPoints = userData['point'] ?? 0;
      //
      //   int newPoints = currentPoints + pointsToAdd;
      //
      //   await userRef.update({'point': newPoints});
      //
      //   showToast(message: 'تم اضافة النقاط', state: ToastStates.SUCCESS);
      // } else {
      //   showToast(
      //       message: 'لم يتم العثور على مستخدم برقم الهاتف المحدد',
      //       state: ToastStates.WARNING);
      // }
    } catch (error) {
      showToast(message: '$error', state: ToastStates.ERROR);
    }
  }
  Future<void> updateUserPoint(
      {required String phoneNumber, required int pointsToAdd}) async {
    try {

      DioHelper.postData(url: 'addbalance', data: {
        'token': CacheHelper.getData(key: 'token'),
        'phone':phoneNumber.trim(),
        "cost":pointsToAdd
      }).then((value) {
        print(value);
        if (value == null) {
    ;
          return;
        }
        if (value.statusCode != 200) {
          if (kDebugMode) {

            showToast(
                  message: 'لم يتم العثور على مستخدم برقم الهاتف المحدد',
                    state: ToastStates.WARNING);
          }

          return;
        }
        if(value.statusCode==200){

          showToast(message: 'تم اضافة النقاط', state: ToastStates.SUCCESS);

        }
      }).catchError((error, stacktrace) {
        if (kDebugMode) {
          print("error: $error\nstacktrace: $stacktrace,\n");
        }
        showToast(message: '$error', state: ToastStates.ERROR);
      });






      // QuerySnapshot querySnapshot = await firestore
      //     .collection('users')
      //     .where('phone', isEqualTo: phoneNumber)
      //     .get();

      // if (querySnapshot.docs.isNotEmpty) {
      //   DocumentReference userRef = querySnapshot.docs[0].reference;
      //
      //   DocumentSnapshot documentSnapshot = await userRef.get();
      //   Map<String, dynamic> userData =
      //       documentSnapshot.data() as Map<String, dynamic>;
      //
      //   int currentPoints = userData['point'] ?? 0;
      //
      //   int newPoints = currentPoints + pointsToAdd;
      //
      //   await userRef.update({'point': newPoints});
      //
      //   showToast(message: 'تم اضافة النقاط', state: ToastStates.SUCCESS);
      // } else {
      //   showToast(
      //       message: 'لم يتم العثور على مستخدم برقم الهاتف المحدد',
      //       state: ToastStates.WARNING);
      // }
    } catch (error) {
      showToast(message: '$error', state: ToastStates.ERROR);
    }
  }
  Future<void> resetUserPoints({required String phoneNumber}) async {
    try {
      DioHelper.postData(url: 'resetUserBalance', data: {
        'token': CacheHelper.getData(key: 'token'),
        'phone':phoneNumber.trim(),

      }).then((value) {
        print(value);
        if (value == null) {

          return;
        }
        if (value.statusCode != 200) {
          if (kDebugMode) {

            showToast(
                message: 'لم يتم العثور على مستخدم برقم الهاتف المحدد',
                state: ToastStates.WARNING);
          }

          return;
        }
        if(value.statusCode==200){

          showToast(message: 'تم تصفير النقاط', state: ToastStates.SUCCESS);

        }
      }).catchError((error, stacktrace) {
        if (kDebugMode) {
          print("error: $error\nstacktrace: $stacktrace,\n");
        }
        showToast(message: '$error', state: ToastStates.ERROR);
      });

    } catch (error) {
      showToast(message: '$error', state: ToastStates.ERROR);
    }
  }

  List<String> mobileNumbers = [];
  List<String> filterNumbers = [];
List<UserModel> user=[];
  Future<void> getMobileNumbers() async {
    try {

      DioHelper.postData(url: 'allusers', data: {
        'token': CacheHelper.getData(key: 'token'),

      }).then((value) {
        print(value);
        if (value == null) {

          return;
        }
        if (value.statusCode != 200) {
          if (kDebugMode) {


          }

          return;
        }
        if(value.statusCode==200){
          List<dynamic> dataList = value.data; // Assuming response.data is a list of users
          user = dataList.map((item) => UserModel.fromJson(item)).toList();
          emit(AppAdminChangeExpandedState());





        }
      }).catchError((error, stacktrace) {
        if (kDebugMode) {
          print("error: $error\nstacktrace: $stacktrace,\n");
        }
        showToast(message: '$error', state: ToastStates.ERROR);
      });


    } catch (error) {
      print('An error occurred while fetching mobile numbers: $error');
    }
  }

  bool isFiltered = false;
  void getFilteredMobileNumbers(String pattern) {
    isFiltered = true;
    emit(AppAdminChangeExpandedState());
    filterNumbers =
        mobileNumbers.where((number) => number.startsWith(pattern)).toList();
  }

  void changeIsFiltered() {
    isFiltered = false;
    emit(AppAdminChangeExpandedState());
  }

  void updateUserData({required int index, required String name, required String phone, required String password}) {

    emit(AppAdminGetUpdateMessagesSuccessState());

    DioHelper.postData(url: 'changeUser', data: {
      'token': CacheHelper.getData(key: 'token'),
      "id":index,
      "name":name,
      "phone":phone,
      "password":password

    }).then((value) {
      print(value);
      if (value == null) {

        return;
      }
      if (value.statusCode != 200) {
        if (kDebugMode) {


        }

        return;
      }
      if(value.statusCode==200){

        emit(AppAdminGetMessagesSuccessState());

        showToast(message: 'تم التعديل بنجاح', state: ToastStates.SUCCESS);




      }
    }).catchError((error, stacktrace) {
      if (kDebugMode) {
        print("error: $error\nstacktrace: $stacktrace,\n");
      }
      showToast(message: '$error', state: ToastStates.ERROR);
    });


  }
}

class UsersMessages {
  List<Messages> messagesData;
  String userId;
  DateTime createdAt;
  UsersMessages({
    required this.messagesData,
    required this.userId,
    required this.createdAt,
  });
  UsersMessages.fromJson(Map<String, dynamic> json)
      : messagesData = json["messagesData"] ?? [],
        userId = json["userId"] ?? '',
        createdAt = json['createdAt'] != null
            ? DateTime.fromMillisecondsSinceEpoch(
                json['createdAt'].millisecondsSinceEpoch)
            : DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'messagesData': messagesData,
      'userId': userId,
      'createdAt': createdAt,
    };
  }
}
