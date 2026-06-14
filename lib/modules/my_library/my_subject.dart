import 'package:a2zlibrary/modules/my_library/myYear.dart';
import 'package:a2zlibrary/modules/my_library/my_lessons.dart';
import 'package:a2zlibrary/shared/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';

import 'package:a2zlibrary/shared/style/icon_broken.dart';

import '../../shared/components/components.dart';



class MySubject extends StatefulWidget {
   MySubject( {required this.year,required this.sem, super.key});
int year;
String sem;
  @override
  State<MySubject> createState() => _MySubjectState();
}

class _MySubjectState extends State<MySubject>{
  List<Map<String, dynamic>> _subjects = [];
  Future<void> _loadMajors() async {
    final majors = await DatabaseHelper.instance.getSubjectsByYear(widget.year,widget.sem);
    setState(() {
      _subjects = majors;
      print(_subjects);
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
                        name: _subjects[index]['name'],
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_){

                            return MyLesson(id: _subjects[index]['id']);

                          }));
                        },
                        icon:IconBroken.Arrow___Left_Circle,

                        containerHeight: 50,



                      ),
                    ],
                  ),
                  itemCount: _subjects.length,
                ),
              )),
        );
      },
    );
  }
}
