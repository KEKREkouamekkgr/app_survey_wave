import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';

Drawer buildAppDrawer(BuildContext context) {
  return Drawer(
    backgroundColor: AppColors.blackWaveColor,
    child: ListView(
      padding: EdgeInsets.zero,
      children: [
        DrawerHeader(
          decoration: BoxDecoration(
            color: AppColors.waveWhiteColor.withOpacity(0.5),
          ),
          child: Text(
            'Menu',
            style: TextStyle(
              color: AppColors.waveWhiteColor,
              fontSize: 24,
            ),
          ),
        ),
        ListTile(
          leading: Icon(Icons.logout, color: Colors.white),
          title: Text(
            'logout'.tr,
            style: TextStyle(color: Colors.white),
          ),
          onTap: () async {
            final prefs = await SharedPreferences.getInstance();
            await prefs.clear(); // ou juste remove('token') etc.
            Get.offAllNamed('/login');
          },
        ),
      ],
    ),
  );
}
