abstract class AdminState {}

class AdminCubitInitialState extends AdminState {}

class ChangeAdminBottomNavState extends AdminState {}

class AppAdminGetMessagesSuccessState extends AdminState {}

class AppAdminGetMessagesErrorState extends AdminState {}

class AppAdminGetUpdateMessagesSuccessState extends AdminState {}

class AppAdminGetUpdateMessagesErrorState extends AdminState {}

class AppAdminUpdateMessagesSuccessState extends AdminState {}

class AppAdminChangeExpandedState extends AdminState {}

class AppAdminChangeDropdownButtonStateState extends AdminState {}

class AppAdminSetSubjectsDataSuccessState extends AdminState {}

class AppAdminPickAndUploadPDFFileLoadingState extends AdminState {}

class AppAdminPickAndUploadPDFFileSuccessState extends AdminState {}

class AppAdminSetSubjectsDataErrorState extends AdminState {
  final String error;

  AppAdminSetSubjectsDataErrorState(this.error);
}
