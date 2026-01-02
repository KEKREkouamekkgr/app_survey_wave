import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';

import 'package:wave_center/app/modules/surveys_cassava_modules/protocol_cmd_cbsd/views/protocol_cmd_cbsd_view.dart';
import '../../surveys_cassava_modules/addSurveysCassava/views/survey_cassava_view.dart';

class ItemsDiseasesView extends GetView {
  const ItemsDiseasesView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("list_diseases".tr),
        backgroundColor: AppColors.waveGreenColor,
        foregroundColor: AppColors.waveWhiteColor,
      ),
      body: IndependentListView(
        title: "",
        items: [
          {
            "text": "CMD/CBSD",
            "route": () => showProtocolModal(
                  onReadProtocol: () => Get.to(() => ProtocolCmdCbsdView()),
                  onGoToForm: () =>
                      Get.to(() => SurveyView()), // Ex. avec cropId
                ),
            "icon": Icons.grass,
            "color": Colors.blue
          },
          {
            "text": "Root Rot ",
            "route": PageB(),
            "icon": Icons.eco,
            "color": Colors.green
          },
          {
            "text": "Bacterial Blight",
            "route": PageA(),
            "icon": Icons.local_florist,
            "color": Colors.orange
          },
          {
            "text": "Cassava Frogskin Disease (CFSD)",
            "route": PageB(),
            "icon": Icons.agriculture,
            "color": Colors.purple
          },
        ],
      ),
    );
  }

  void showProtocolModal({
    required VoidCallback onReadProtocol,
    required VoidCallback onGoToForm,
  }) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 15,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.info_outline, size: 40, color: Colors.blueAccent),
            const SizedBox(height: 10),
            Text(
              "adc".tr,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Veuillez lire attentivement le protocole avant de remplir le formulaire.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                Get.back();
                onReadProtocol();
              },
              icon: Icon(Icons.menu_book, color: Colors.white),
              label: Text("read_pro".tr),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.indigo,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {
                Get.back();
                onGoToForm();
              },
              icon: const Icon(Icons.edit_document, color: Colors.white),
              label: Text("auf".tr),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Colors.green,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15)),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}

class IndependentListView extends StatelessWidget {
  final String title;
  final List<Map<String, dynamic>> items;

  IndependentListView({required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.all(5),
          child: Text(title,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ),
        Expanded(
          child: AnimationLimiter(
            child: ListView.builder(
              padding: EdgeInsets.all(5),
              physics: BouncingScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return AnimatedListItem(
                  text: items[index]["text"],
                  destination: items[index]["route"],
                  icon: items[index]["icon"],
                  color: items[index]["color"],
                  index: index,
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class AnimatedListItem extends StatelessWidget {
  final String text;
  final dynamic destination; // ← ici
  final IconData icon;
  final Color color;
  final int index;

  AnimatedListItem({
    required this.text,
    required this.destination,
    required this.icon,
    required this.color,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return AnimationConfiguration.staggeredList(
      position: index,
      duration: Duration(milliseconds: 800),
      child: SlideAnimation(
        horizontalOffset: 30,
        child: ScaleAnimation(
          child: GestureDetector(
            onTap: () {
              // 👇 Type-safe : si c'est une fonction, on l'appelle
              if (destination is Function) {
                destination();
              }
              // 👇 Sinon, on suppose que c'est un Widget à naviguer
              else if (destination is Widget) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => destination),
                );
              }
            },
            child: Container(
              margin: EdgeInsets.only(bottom: 15),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedRotation(
                    turns: 1.5,
                    duration: Duration(milliseconds: 800),
                    child: AnimatedScale(
                      scale: 1.3,
                      duration: Duration(milliseconds: 500),
                      child: Icon(icon, size: 50, color: Colors.white),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    text.tr,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Les pages vers lesquelles les éléments redirigent
class PageA extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Page A")),
        body: Center(child: Text("Bienvenue sur Page A")));
  }
}

class PageB extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: Text("Page B")),
        body: Center(child: Text("Bienvenue sur Page B")));
  }
}
