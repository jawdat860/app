import 'package:a2zlibrary/modules/my_library/myYear.dart';
import 'package:a2zlibrary/modules/my_library/show_lesson.dart';
import 'package:a2zlibrary/shared/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';

import 'package:a2zlibrary/shared/style/icon_broken.dart';

import '../../shared/components/components.dart';



class MyLesson extends StatefulWidget {
   MyLesson({required this.id,super.key});
int id;
  @override
  State<MyLesson> createState() => _MyLessonState();
}

class _MyLessonState extends State<MyLesson>{
  List<Map<String, dynamic>> _majors = [];
  Future<void> _loadMajors() async {
    final majors = await DatabaseHelper.instance.getLecturesBySubject(widget.id);
    setState(() {
      _majors = majors;
      print(_majors);
    });

  }
  @override
  void initState() {
    super.initState();
    _loadMajors();
  }

  @override

  Widget build(BuildContext context) {




    return BlocConsumer<AppCubit, AppState>(
      listener: (context, state) {},
      builder: (context, state) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Scaffold(
              appBar: AppBar(),
              body: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemBuilder: (context, index) => Column(
                    children: [
                      itemBuilder(
                        context: context,
                        name: _majors[index]['title'],
                        onTap: () {

                          Navigator.push(context, MaterialPageRoute(builder: (_){

                            return OffilnePdfScreen(lectureIndex: _majors[index]['encrypted_path'], isPractical: true);

                          }));
                        },
                        icon:IconBroken.Arrow___Left_Circle,

                        containerHeight: 50,



                      ),
                    ],
                  ),
                  itemCount: _majors.length,
                ),
              )),
        );
      },
    );
  }
}
