import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';

class MyLibraryScreen extends StatelessWidget {


  MyLibraryScreen({
    Key? key,

  }) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(),
          body: Container()
        );
      },
    );
  }
}
