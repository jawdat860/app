
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:a2zlibrary/modules/admins/screen/edit_data_screen.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:a2zlibrary/shared/components/constants.dart';
import 'package:a2zlibrary/shared/network/local/cache_helper.dart';
import 'package:a2zlibrary/shared/style/icon_broken.dart';

class AdminsScreen extends StatelessWidget {
  const AdminsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var passAdminController = TextEditingController();
    void submitAdmin() {
      CacheHelper.saveData(key: "adminPass", value: true).then(
        (value) {
          adminPass = true;
          navigateTo(context: context, widget: const EditDataScreen());
          showToast(message: "Done", state: ToastStates.SUCCESS);
        },
      ).catchError((error) {
        showToast(message: error.toString(), state: ToastStates.ERROR);
      });
    }

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          width: double.infinity,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(
                  IconBroken.Lock,
                  size: 100,
                  color: Color.fromARGB(255, 16, 48, 65),
                ),
                const SizedBox(
                  height: 40,
                ),
                defaultTextForm(
                  radius: 30,
                  controller: passAdminController,
                  label: "Password",
                  type: TextInputType.visiblePassword,
                  prefix: IconBroken.Password,
                  isPassword: true,
                  onSubmitted: (value) {
                    if (value == "A2Z.093149790") {
                      submitAdmin();
                    }
                    return null;
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                defaultButton(
                  raduis: 25,
                  color: const Color.fromARGB(255, 16, 48, 65),
                  text: "submit",
                  onPressed: () {
                    if (passAdminController.text == "A2Z.093149790") {
                      submitAdmin();
                    }
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
