import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ItemsBananaSurveysDraftsView extends GetView {
  const ItemsBananaSurveysDraftsView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ItemsBananaSurveysDraftsView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ItemsBananaSurveysDraftsView is working roland',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
