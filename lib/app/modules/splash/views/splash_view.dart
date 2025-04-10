import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../utils/constants/colors.dart';
import '../controllers/splash_controller.dart';

class SplashView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Initialize the controller
    final SplashController controller = Get.put(SplashController());

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background image with reduced opacity
          Positioned(
            bottom: -30,
            left: -10,
            right: -15,
            child: Opacity(
              opacity: 0.07,
              child: ColorFiltered(
                colorFilter: const ColorFilter.matrix(<double>[
                  0.2126, 0.7152, 0.0722, 0, 0, // red
                  0.2126, 0.7152, 0.0722, 0, 0, // green
                  0.2126, 0.7152, 0.0722, 0, 0, // blue
                  0, 0, 0, 1, 0,               // alpha
                ]),
                child: Image.asset(
                  'assets/logos/logo.png',
                  fit: BoxFit.contain,
                  width: double.infinity,
                ),
              ),
            ),
          ),

          // Main content
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top: 200, bottom: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                      'assets/logos/logo.png',
                      height: 330,
                      width: 330,
                      fit: BoxFit.cover,
                    ),
                  //SizedBox(height: 20),
                  // Text(
                  //   'The Federal Supreme Court of Ethiopia',
                  //   style: TextStyle(
                  //     fontSize: 18,
                  //     fontWeight: FontWeight.bold,
                  //     color: TColors.primary,
                  //   ),
                  // ),
                  // Text(
                  //   'የኢትዮጵያ ፌዴራል ጠቅላይ ፍ/ቤት',
                  //   style: TextStyle(
                  //     fontFamily: 'NokiaPureheadline',
                  //     fontSize: 26,
                  //     fontWeight: FontWeight.w600,
                  //     color: TColors.primary,
                  //   ),
                  // ),
                  Spacer(),
                  Image.asset(
                    'assets/load.gif',
                    height: 160,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Ministry of Justice Ethiopia',
                    style: TextStyle(fontSize: 14, color: Colors.black),
                  ),
                  Text(
                    'Developed by Ethiopian Artificial Intelligence Institute',
                    style: TextStyle(fontSize: 12, color: Colors.black),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
