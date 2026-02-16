import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:upgrader/upgrader.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/data/databases/Helpers/drawer.dart';
import 'package:wave_center/app/modules/home/views/items_cassava_surveys_drafts_view.dart';
import 'package:wave_center/app/modules/home/views/items_crops_view.dart';
import 'items_cassava_surveys_online_view.dart';

class HomeView extends StatelessWidget {
  final List<Map<String, dynamic>> stats = [
    {"title": "nds", "value": 120, "icon": Icons.list, "color": Colors.blue},
    {"title": "bs", "value": 85, "icon": Icons.eco, "color": Colors.green},
    {"title": "cdc", "value": 35, "icon": Icons.warning, "color": Colors.red},
    {"title": "ee", "value": 105, "icon": Icons.send, "color": Colors.purple},
  ];

  final List<Map<String, dynamic>> items = [
    {
      "text": "survs",
      "route": ItemsCropsView(),
      "color": Colors.blue,
      "icon": Icons.supervisor_account_rounded
    },
    {
      "text": "brl",
      "route": ItemsSurveysDraftsView(),
      "color": Colors.green,
      "icon": Icons.drafts_rounded
    },
    {
      "text": "survs_vd",
      "route": ItemsSurveysOnlineView(),
      "color": Colors.orange,
      "icon": Icons.vertical_align_bottom_rounded
    },
  ];

  @override
  Widget build(BuildContext context) {
    return UpgradeAlert(
      child: Scaffold(
        appBar: AppBar(
          title: Text("dash".tr),
          // centerTitle: true,
          backgroundColor: AppColors.waveGreenColor,
          foregroundColor: AppColors.waveWhiteColor,
          actions: [
            DropdownButton(
                iconSize: 35,
                hint: Text(
                  'language'.tr,
                  style: TextStyle(color: AppColors.waveWhiteColor),
                ),
                items: [
                  buildDropItem('English', 'en'),
                  buildDropItem('Français', 'fr'),
                ],
                onChanged: (value) {
                  Get.updateLocale(Locale(value));
                })
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("stat_gen".tr,
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.1,
                  ),
                  itemCount: stats.length,
                  itemBuilder: (context, index) {
                    return StatisticCard(
                      title: stats[index]["title"],
                      value: stats[index]["value"],
                      icon: stats[index]["icon"],
                      color: stats[index]["color"],
                    );
                  },
                ),
                // Text("edp".tr, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                // Container(height: 190, child: PlantPieChart()),
                SizedBox(height: 10),
                Text("nav".tr,
                    style:
                        TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 1,
                  ),
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return AnimatedGridItem(
                      text: items[index]["text"],
                      destination: items[index]["route"],
                      color: items[index]["color"],
                      icon: items[index]["icon"],
                      index: index,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        drawer: buildAppDrawer(context),
      ),
    );
  }

  DropdownMenuItem buildDropItem(String langue, String value) {
    return DropdownMenuItem(
      value: value,
      child: Text(
        langue,
        style: const TextStyle(fontSize: 20, color: Colors.black),
      ),
    );
  }
}

class StatisticCard extends StatelessWidget {
  final String title;
  final int value;
  final IconData icon;
  final Color color;

  StatisticCard(
      {required this.title,
      required this.value,
      required this.icon,
      required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
              backgroundColor: color,
              radius: 25,
              child: Icon(icon, color: Colors.white, size: 28)),
          SizedBox(height: 10),
          Text(title.tr,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold)),
          Text("$value",
              style: TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }
}

// class PlantPieChart extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return PieChart(
//       PieChartData(
//         sections: [
//           PieChartSectionData(value: 85, title: "health".tr, color: Colors.green, radius: 50),
//           PieChartSectionData(value: 35, title: "disease".tr, color: Colors.red, radius: 50),
//         ],
//         sectionsSpace: 2,
//         centerSpaceRadius: 50,
//       ),
//     );
//   }
// }

class AnimatedGridItem extends StatelessWidget {
  final String text;
  final Widget destination;
  final Color color;
  final IconData icon;
  final int index;

  AnimatedGridItem(
      {required this.text,
      required this.destination,
      required this.color,
      required this.icon,
      required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => destination),
        );
      },
      child: Container(
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(15)),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.white),
            SizedBox(height: 10),
            Text(text.tr,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

class PageA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Validés")),
        body: Center(child: Text("En Construction")));
  }
}
