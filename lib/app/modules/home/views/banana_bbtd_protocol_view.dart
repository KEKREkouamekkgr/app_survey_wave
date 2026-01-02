import 'package:flutter/material.dart';

import 'package:get/get.dart';

class BananaBbtdProtocolView extends GetView {
  const BananaBbtdProtocolView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BananaBbtdProtocolView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'BananaBbtdProtocolView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
