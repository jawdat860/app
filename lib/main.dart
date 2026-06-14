import 'dart:convert';

import 'package:a2zlibrary/layout/layout_screen.dart';
import 'package:a2zlibrary/model/user_model.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_cubit.dart';
import 'package:a2zlibrary/modules/login/login_screen.dart';
import 'package:a2zlibrary/modules/my_library/MyMajors.dart';
import 'package:a2zlibrary/service/download.dart';
import 'package:a2zlibrary/shared/bloc_observer.dart';
import 'package:a2zlibrary/shared/components/constants.dart';
import 'package:a2zlibrary/shared/my_http_overrides.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/network/remote/dio_helper.dart';
import 'package:a2zlibrary/shared/style/themes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:io';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'layout/cubit/app_cubit.dart';
import 'modules/splash_screen.dart';
import 'modules/update/update_screen.dart';

void main() async {
  Widget startWidget = LoginScreen();
  WidgetsFlutterBinding.ensureInitialized();
  Bloc.observer = MyBlocObserver();
  HttpOverrides.global = MyHttpOverrides();
  DioHelper.init();
  await CacheHelper.init();
  bool hasInternet = await checkInternetConnection();
  String? updateUrl;
  int? currentVersion = 5;
  int appVersion = 1;
  adminPass = CacheHelper.getData(key: "adminPass") ?? false;
  uID = CacheHelper.getData(key: 'token') ?? "";
  if (hasInternet) {
  await DioHelper.getData(url: 'update').then((value) {
    print(value.data);
    appVersion = value.data['version'];
    updateUrl = value.data['url'];
  });


    if (currentVersion == appVersion) {
      if (uID != "") {
        await DioHelper.postData(url: 'profile',data: {

'token':uID
        }).then((value) {
if(value.statusCode==200 || value.statusCode==201){
UserModel user= UserModel.fromJson(value.data);
if(user.shouldReset=="1"){
  performFullReset();


}
  startWidget = LayoutScreen();
}else{


  startWidget = LoginScreen();
}


        }).catchError((e){

          startWidget = LoginScreen();
        });

      }
    } else {

      startWidget = UpdateScreen(updateUrl: updateUrl);
    }
  } else {
    if (uID != "") {
    startWidget = MyMajors();}
    else{
      startWidget = LoginScreen();


    }
  }
  runApp(MyApp(startWidget: startWidget));
}

class MyApp extends StatelessWidget {
  final Widget startWidget;

  MyApp({super.key, required this.startWidget});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create:
              (context) =>
                  AppCubit()
                    ..getUserData()
                    ..getMessages(),
        ),
        BlocProvider(
          create:
              (context) =>
                  AdminCubit()
                    ..adminGetUpdateMessages()
                    ..getMobileNumbers(),
        ),
      ],

      child: Directionality(
        textDirection: TextDirection.rtl,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: lightTheme,
          home: SplashScreen(startWidget: startWidget),
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
        ),
      ),
    );
  }
}
