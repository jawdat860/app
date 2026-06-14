import 'dart:io';

import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';
import 'package:a2zlibrary/service/download.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';


class OffilnePdfScreen extends StatefulWidget {

  final String lectureIndex;
  final bool isPractical;

  OffilnePdfScreen(
      {Key? key,
        required this.lectureIndex,
        required this.isPractical})
      : super(key: key);

  @override
  State<OffilnePdfScreen> createState() => _OffilnePdfScreenState();
}

class _OffilnePdfScreenState extends State<OffilnePdfScreen> {


  String? tempFilePath;
  bool isLoading = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    getTemp();

  }

  getTemp()async{

    try {
      String newFile = await saveDecryptedPdfToTemp(widget.lectureIndex);
      setState(() {
        tempFilePath = newFile;
        isLoading = false;
      });
    }
    catch (e) {
    // تعامل مع الخطأ هنا لو حابب
    setState(() {
    isLoading = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('فشل فك التشفير أو التحميل: $e')));
    }
  }



  @override
  void dispose() {
    // احذف الملف المؤقت عند الخروج
    if (tempFilePath != null) {
      File(tempFilePath!).delete();
    }
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {


    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            leading: Text(""),
          ),
          body:isLoading
              ? const Center(child: CircularProgressIndicator())
              : tempFilePath != null
              ? PDF().fromPath(tempFilePath!)
              : const Center(child: Text('لا يوجد ملف للعرض')),
        );
      },
    );
  }
}

Future<void> block() async {
  // await FlutterWindowManager.addFlags(FlutterWindowManager.FLAG_SECURE);
}
