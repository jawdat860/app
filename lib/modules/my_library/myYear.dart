import 'package:a2zlibrary/modules/my_library/my_subject.dart';
import 'package:a2zlibrary/shared/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/layout/cubit/app_cubit.dart';
import 'package:a2zlibrary/layout/cubit/app_state.dart';

import 'package:a2zlibrary/shared/style/icon_broken.dart';

import '../../shared/components/components.dart';



class MyYears extends StatefulWidget {
   MyYears({super.key,required this.id});
  int id;

  @override
  State<MyYears> createState() => _MyYearsState();
}

class _MyYearsState extends State<MyYears>{
  List<Map<String, dynamic>> _years = [];
  Future<void> _loadYears() async {
    final years=await DatabaseHelper.instance.getYearsByMajor(widget.id);
    setState(() {
      _years = years;
      print(_years);
    });

  }
  @override
  void initState() {
    super.initState();
    _loadYears();
  }

  @override

  Widget build(BuildContext context) {


    var cubit = AppCubit.get(context);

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
                        name: _years[index]['name'],
                        onTap: () {
                          cubit.changeExpanded(index);
                        },
                        icon: cubit.isChapterExpanded[index]
                            ? IconBroken.Arrow___Down_Circle
                            : IconBroken.Arrow___Left_Circle,

                        isExpanded: cubit.isChapterExpanded[index],
                        containerHeight:
                        cubit.isChapterExpanded[index] ? 90 : 50,

                        firstButtonFunction: () {
              Navigator.push(context, MaterialPageRoute(builder: (_){return MySubject(year: _years[index]['id'],sem:'الفصل الاول');}));
                        },
                        secondButtonFunction: () {
                          Navigator.push(context, MaterialPageRoute(builder: (_){return MySubject(year: _years[index]['id'],sem:'الفصل الثاني');}));

                        },

                      ),
                    ],
                  ),
                  itemCount: _years.length,
                ),
              )),
        );
      },
    );
  }
}
