import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
// import 'package:flutter_windowmanager/flutter_windowmanager.dart';

class PdfScreen extends StatelessWidget {

  final String lectureIndex;
  final bool isPractical;

  PdfScreen(
      {Key? key,
        required this.lectureIndex,
      required this.isPractical})
      : super(key: key);
  @override
  Widget build(BuildContext context) {
    block();
    var cubit = AppCubit.get(context);
    String url;

    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: Text(""),
          ),
          body: const PDF().cachedFromUrl(
            "https://new.step-alpha.com/a2z_backend/public/storage/"+lectureIndex,
            placeholder: (progress) => Center(child: Text('$progress %')),
            errorWidget: (error) => Center(child: Text(error.toString())),
          ),
        );
      },
    );
  }
}

Future<void> block() async {
 // await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
}
