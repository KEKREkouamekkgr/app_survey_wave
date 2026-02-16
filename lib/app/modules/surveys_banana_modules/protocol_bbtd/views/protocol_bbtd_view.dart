import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:wave_center/app/routes/app_pages.dart';
import '../../addSurveysBanana/views/add_surveys_banana_view.dart';
import '../controllers/protocol_bbtd_controller.dart';

class ProtocolBbtdView extends GetView<ProtocolBbtdController> {
  const ProtocolBbtdView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5.0, vertical: 0.0),
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Image.asset('assets/images/logo_wave.png'),
                SizedBox(height: 15),
                Text(
                  "protocole_bbtd_1".tr,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                SizedBox(height: 25),
                Image.asset('assets/images/Image1.png'),
                SizedBox(height: 20),
                Text(
                  "protocole_bbtd_2".tr,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                SizedBox(height: 25),
                Image.asset('assets/images/Image2.png'),
                SizedBox(height: 10),
                Text(
                  "protocole_bbtd_3".tr,
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    // Get.toNamed(Routes.ADD_SURVEYS_BANANA);
                    Get.to(() => AddSurveysBananaView());
                  },
                  icon: const Icon(Icons.edit_document),
                  label: Text(
                    "auf".tr,
                    style: TextStyle(fontSize: 20),
                  ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 100),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
