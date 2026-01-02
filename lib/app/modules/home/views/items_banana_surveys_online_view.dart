import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ItemsBananaSurveysOnlineView extends GetView {
  const ItemsBananaSurveysOnlineView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ItemsBananaSurveysOnlineView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ItemsBananaSurveysOnlineView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
