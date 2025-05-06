import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/otpsignup_controller.dart';

class OtpsignupView extends GetView<OtpsignupController> {
  const OtpsignupView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('OtpsignupView'),
        centerTitle: true,
      ),
      body: const Center(
        child: Text(
          'OtpsignupView is working',
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
