
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_cubit.dart';
import 'package:a2zlibrary/modules/admins/cubit/admin_cubit_state.dart';
import 'package:a2zlibrary/shared/components/components.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var phoneController = TextEditingController();
    var pointController = TextEditingController();
    return BlocConsumer<AdminCubit, AdminState>(
      listener: (context, state) {},
      builder: (context, state) {
        var cubit = AdminCubit.get(context);

        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                defaultTextForm(
                    controller: phoneController,
                    label: "phone Number",
                    onChanged: (value) {
                      if (value.isEmpty) {
                        cubit.changeIsFiltered();
                      } else {
                        cubit.getFilteredMobileNumbers(value);
                      }
                    },
                    type: TextInputType.phone),
                if (cubit.isFiltered) ...[
                  ListView.builder(
                    shrinkWrap: true,
                    itemCount: cubit.filterNumbers.length <= 3
                        ? cubit.filterNumbers.length
                        : 3,
                    itemBuilder: (context, index) {
                      String suggestion = cubit.filterNumbers[index];
                      return ListTile(
                        title: Text(
                          suggestion,
                          style: TextStyle(color: Colors.black),
                        ),
                        onTap: () {
                          cubit.changeIsFiltered();
                          phoneController.text = suggestion;
                        },
                      );
                    },
                  )
                ],
                const SizedBox(
                  height: 20,
                ),
                defaultTextForm(
                    controller: pointController,
                    label: "point",
                    type: TextInputType.phone),
                const SizedBox(
                  height: 20,
                ),
                defaultButton(
                    raduis: 25,
                    fontSize: 18,
                    height: 60,
                    text: "Add",
                    onPressed: () {
                      cubit.updateUserPoint(
                        pointsToAdd: int.parse(pointController.text),
                        phoneNumber: phoneController.text,
                      );
                    }),
SizedBox(height: 10,),
                defaultButton(
                    raduis: 25,
                    fontSize: 18,
                    height: 60,
                    color: Colors.red,
                    text: "Reset Points",
                    onPressed: () {
                      cubit.resetUserPoint(

                      );
                    })
              ],
            ),
          ),
        );
      },
    );
  }
}
