import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/protocol_bbtd_controller.dart';

class ProtocolBbtdView extends GetView<ProtocolBbtdController> {
  const ProtocolBbtdView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ProtocolBbtdView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'ProtocolBbtdView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
