
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_cubit.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_state.dart';
import 'package:a2zlibrary/shared/components/components.dart';

class UploadScreen extends StatelessWidget {
  const UploadScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminCubit, AdminState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AdminCubit.get(context);

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                itemDropdownBuilder(
                    value: cubit.specializationOption,
                    onChanged: (newValue) {
                      cubit.changeSpecializationOptionState(newValue: newValue);
                    },
                    items: cubit.specializationNames),
                const SizedBox(
                  height: 15,
                ),
                itemDropdownBuilder(
                    value: cubit.yearOption,
                    onChanged: (newValue) {
                      cubit.changeYearOptionState(newValue: newValue);
                    },
                    items: cubit.yearNumbers),
                const SizedBox(
                  height: 15,
                ),
                itemDropdownBuilder(
                    value: cubit.seasonOption,
                    onChanged: (newValue) {
                      cubit.changeSeasonOptionState(newValue: newValue);
                    },
                    items: cubit.seasonNames),
                const SizedBox(
                  height: 15,
                ),
                itemDropdownBuilder(
                    value: cubit.typeOption,
                    onChanged: (newValue) {
                      cubit.changeTypeOptionState(newValue: newValue);
                    },
                    items: cubit.typeNames),
                const SizedBox(
                  height: 15,
                ),
                itemDropdownBuilder(
                    value: cubit.subjectOption,
                    onChanged: (newValue) {
                      cubit.changeSubjectOptionState(newValue: newValue);
                    },
                    items: cubit.subjectList),
                TextFormField(
                  controller: cubit.lectureNameController,
                  decoration: InputDecoration(
                    labelText: "اسم المحاضرة ",
                    hintText: "ادخل اسم المحاضرة ",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const SizedBox(
                  height: 25,
                ),
                defaultButton(
                    raduis: 25,
                    fontSize: 18,
                    height: 60,
                    text: cubit.fileName ?? "select file",
                    onPressed: () {
                      cubit.pickAndUploadPDFFile(
                        specializationName: cubit.specializationOption,
                        yearName: cubit.yearOption,
                        seasonName: cubit.seasonOption,
                        subjectName: cubit.subjectOption,
                        typeName: cubit.typeOption,
                      );
                    }),
                if (cubit.uploadProgress != null)
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text((cubit.uploadProgress! * 100).toStringAsFixed(0)+"%"),
                  ),
                // if (cubit.downloadURLReady) ...[
                //   const SizedBox(
                //     height: 15,
                //   ),
                //   defaultButton(
                //       raduis: 25,
                //       text: "upload",
                //       fontSize: 18,
                //       height: 60,
                //       onPressed: () {
                //         cubit.setSubjectsData(
                //           specializationName: cubit.specializationOption,
                //           yearName: cubit.yearOption,
                //           seasonName: cubit.seasonOption,
                //           subjectName: cubit.subjectOption,
                //         );
                //       })
                // ],
              ],
            ),
          ),
        );
      },
    );
  }
}

Widget itemDropdownBuilder(
    {required dynamic value,
    required void Function(dynamic)? onChanged,
    required List<dynamic>? items}) {
  return Container(
    decoration: BoxDecoration(
      border: Border.all(
        color: Colors.black,
      ),
      borderRadius: BorderRadius.circular(50),
    ),
    child: DropdownButton(
      style: const TextStyle(color: Colors.black),
      isExpanded: true,
      underline: const SizedBox(),
      padding: const EdgeInsetsDirectional.all(10),
      borderRadius: const BorderRadius.all(Radius.circular(25)),
      value: value,
      onChanged: onChanged,
      items: items!.map((option) {
        return DropdownMenuItem(
          value: option,
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: 5, end: 5),
            child: Text(option),
          ),
        );
      }).toList(),
      hint: const Padding(
        padding: EdgeInsetsDirectional.only(start: 5, end: 5),
        child: Text('Select an option'),
      ),
    ),
  );
}
