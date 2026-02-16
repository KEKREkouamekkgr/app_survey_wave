import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:wave_center/app/data/constants/app_colors.dart';
import 'package:wave_center/app/modules/surveys_cassava_modules/gestionSurveysCassava/views/gestion_surveys_drafts_view.dart';

import '../../surveys_banana_modules/gestionSurveysBanana/views/gestion_surveys_banana_drafts_view.dart';

class ItemsSurveysDraftsView extends GetView {
  const ItemsSurveysDraftsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("lists_plants".tr),
        // centerTitle: true,
        backgroundColor: AppColors.waveGreenColor,
        foregroundColor: AppColors.waveWhiteColor,
      ),
      body: IndependentListView(
        title: "",
        items: [
          {
            "text": "cass",
            "route": GestionSurveysDraftsView(),
            "icon": Icons.grass,
            "color": Colors.blue
          },
          {
            "text": "bana",
            "route": GestionSurveysBananaView(),
            "icon": Icons.eco,
            "color": Colors.green
          },
          {
            "text": "pota",
            "route": PageA(),
            "icon": Icons.local_florist,
            "color": Colors.orange
          },
          {
            "text": "ym",
            "route": PageB(),
            "icon": Icons.agriculture,
            "color": Colors.purple
          },
          {
            "text": "rc",
            "route": PageA(),
            "icon": Icons.rice_bowl,
            "color": Colors.red
          },
          {
            "text": "mang",
            "route": PageB(),
            "icon": Icons.park,
            "color": Colors.teal
          },
        ],
      ),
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
  final Widget destination;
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
      duration: Duration(milliseconds: 800), // Animation rapide et fluide
      child: SlideAnimation(
        horizontalOffset: 30,
        child: ScaleAnimation(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => destination),
              );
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
                        color: Colors.white),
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
