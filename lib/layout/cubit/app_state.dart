abstract class AppState {}

class AppInitialState extends AppState {}

class ChangeBottomNavState extends AppState {}

class ChangeExpandedState extends AppState {}

class ChangePointSuccessState extends AppState {}

class ChangePointErrorState extends AppState {}

class NewOrderSuccessState extends AppState {}

class NewOrderErrorState extends AppState {}

class AppGetUserDataLoadingState extends AppState {}

class AppGetUserDataSuccessState extends AppState {}

class AppGetUserDataErrorState extends AppState {
  final String error;

  AppGetUserDataErrorState(this.error);
}

class AppGetUsersDataLoadingState extends AppState {}

class AppGetUsersDataSuccessState extends AppState {}

class AppGetUsersDataErrorState extends AppState {
  final String error;

  AppGetUsersDataErrorState(this.error);
}

class AppGetAdminsSuccessState extends AppState {}

class AppGetAdminsErrorState extends AppState {
  final String error;

  AppGetAdminsErrorState(this.error);
}

class AppGetSubjectsDataLoadingState extends AppState {}

class AppGetSubjectsDataSuccessState extends AppState {}

class AppGetSubjectsDataErrorState extends AppState {
  final String error;

  AppGetSubjectsDataErrorState(this.error);
}

class AppGetLectureDataLoadingState extends AppState {}

class AppGetLectureDataSuccessState extends AppState {}

class AppGetLectureDataErrorState extends AppState {
  final String error;

  AppGetLectureDataErrorState(this.error);
}

class AppDeleteLectureLoadingState extends AppState {}

class AppDeleteLectureSuccessState extends AppState {}

class AppDeleteLectureErrorState extends AppState {}

class AppChangeBottomSheetState extends AppState {}
