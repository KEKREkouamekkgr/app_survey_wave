import 'package:flutter/material.dart';
import 'package:upgrader/upgrader.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/routes/app_pages.dart';
import 'package:wave_center/app/utils/languageTranslation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Only call clearSavedSettings() during testing to reset internal values.
  await Upgrader.clearSavedSettings();
  // 👇 Initialise ton controller ici

  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Wave Center",
      translations: LanguageTranslation(),
      locale: Get.deviceLocale,
      fallbackLocale: Locale('en', 'US'),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      smartManagement: SmartManagement.full,
      // home: HomePage(),
    ),
  );
}
