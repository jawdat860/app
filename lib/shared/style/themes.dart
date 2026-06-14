
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'colors.dart';

ThemeData lightTheme = ThemeData(

  cardTheme:CardThemeData(elevation: 10),

  iconTheme: const IconThemeData(color: Colors.white),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: defaultPrimaryColor, hoverColor: Colors.white),
  primaryColor: defaultColor,
  appBarTheme: const AppBarTheme(
    titleTextStyle: TextStyle(
      color: Color.fromARGB(255, 16, 48, 65),
      fontWeight: FontWeight.bold,
      fontSize: 20,
    ),
    actionsIconTheme: IconThemeData(
      color: Color.fromARGB(255, 16, 48, 65),
    ),
    iconTheme: IconThemeData(
      color: Color.fromARGB(255, 16, 48, 65),
    ),
    backgroundColor: Colors.white,
    systemOverlayStyle: SystemUiOverlayStyle(
      statusBarColor: Colors.white,
      systemNavigationBarColor: Colors.white,
      statusBarIconBrightness: Brightness.dark,
    ),
    elevation: 0.0,
  ),
  textTheme: TextTheme(
    titleMedium: TextStyle(color: Colors.white),
  ),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Colors.white,
    elevation: 5.0,
    type: BottomNavigationBarType.fixed,
    selectedItemColor: defaultColor,
    unselectedItemColor: Colors.grey,
  ),
  scaffoldBackgroundColor: Colors.white,
);
/// | NAME       | SIZE |  WEIGHT |  SPACING |             |
/// |------------|------|---------|----------|-------------|
/// | headline1  | 96.0 | light   | -1.5     |             |
/// | headline2  | 60.0 | light   | -0.5     |             |
/// | headline3  | 48.0 | regular |  0.0     |             |
/// | headline4  | 34.0 | regular |  0.25    |             |
/// | headline5  | 24.0 | regular |  0.0     |             |
/// | headline6  | 20.0 | medium  |  0.15    |             |
/// | subtitle1  | 16.0 | regular |  0.15    | titleMedium |
/// | subtitle2  | 14.0 | medium  |  0.1     | titleSmall |
/// | body1      | 16.0 | regular |  0.5     | (bodyText1) |
/// | body2      | 14.0 | regular |  0.25    | (bodyText2) |
/// | button     | 14.0 | medium  |  1.25    |             |
/// | caption    | 12.0 | regular |  0.4     |  bodySmall  |
/// | overline   | 10.0 | regular |  1.5     |             |