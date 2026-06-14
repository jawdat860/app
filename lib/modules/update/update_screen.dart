
import 'package:flutter/material.dart';
import 'package:a2zlibrary/shared/components/components.dart';
import 'package:url_launcher/url_launcher.dart';

class UpdateScreen extends StatelessWidget {
  final String? updateUrl;
  UpdateScreen({super.key, required this.updateUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.system_update_tv_outlined,
                    color: Colors.grey,
                    size: 75,
                  ),
                  SizedBox(
                    height: 15,
                  ),
                  Text(
                    "يجب تحديث التطبيق",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Card(
            color: Colors.white,
            margin: EdgeInsets.zero,
            elevation: 20,
            child: Container(
              width: double.infinity,
              child: defaultTextButton(
                data: "تنزيل",
                size: 25,
                weight: FontWeight.bold,
                function: () {
                  launchUrl(Uri.parse("$updateUrl"));
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<void> launchUrl1(updateUrl) async {
  if (!await launchUrl(updateUrl)) {
    throw Exception('Could not launch $updateUrl');
  }
}
