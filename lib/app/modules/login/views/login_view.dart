import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../routes/app_pages.dart';
import '../../../utils/constants/colors.dart';
import '../../forget/controllers/forget_controller.dart';
import '../../forget/views/forget_view.dart';
import '../../signup/controllers/signup_controller.dart';
import '../../signup/views/signup_view.dart';
import '../../../utils/validators/phone_validator.dart';
import '../controllers/login_controller.dart';

class LoginView extends GetView<LoginController> {
   LoginView({super.key});

  void _showLanguageSelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.35,
          minChildSize: 0.2,
          maxChildSize: 0.5,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 12,
                    offset: Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 10),
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Text(
                      'Select Language',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      itemCount: _languages.length,
                      itemBuilder: (context, index) {
                        return _buildLanguageTile(
                          language: _languages[index]['name']!,
                          locale: _languages[index]['locale']!,
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  final List<Map<String, String>> _languages = [
    {'name': 'Amharic', 'locale': 'am'},
    {'name': 'Afaan Oromo', 'locale': 'om'},
    {'name': 'Tigrigna', 'locale': 'ti'},
    {'name': 'Somali', 'locale': 'so'},
    {'name': 'English', 'locale': 'en'},
  ];

  Widget _buildLanguageTile({
    required String language,
    required String locale,
  }) {
    bool isSelected = Get.locale?.languageCode == locale;

    return GestureDetector(
      onTap: () {
        Get.updateLocale(Locale(locale));
        Get.back();
      },
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 4),
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue[50] : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? Colors.blue[300]! : Colors.grey[200]!,
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              language,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected ? Colors.blue[800] : Colors.black87,
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check,
                size: 18,
                color: Colors.blue[800],
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Iconsax.global, color: TColors.secondary),
            onPressed: () {
              _showLanguageSelection(context);
            },
          ),
          IconButton(
            icon: Icon(Iconsax.message_question, color: TColors.secondary),
            onPressed: controller.showHelpToast,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo Section
              Column(
                children: [
                  Image.asset(
                    'assets/logos/logo.png',
                    height: 360,
                    width: 360,
                    fit: BoxFit.cover,
                  ),
                ],
              ),
              // Input Field Container
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 15,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    // Email Field
                    Obx(() => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: controller.emailController,
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (value) {
                            final identifier = value.trim();
                            if (!GetUtils.isEmail(identifier) &&
                                !isEthiopianPhoneNumber(identifier)) {
                              controller.emailError.value =
                                  'Enter a valid email or Ethiopian phone number';
                            } else {
                              controller.emailError.value = '';
                            }
                          },
                          decoration: InputDecoration(
                            labelText: 'Email or phone number',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.grey.shade400,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: TColors.secondary,
                                width: 2,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 20),
                            prefixIcon: Icon(Iconsax.card_edit),
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (controller.emailError.isNotEmpty)
                          Text(
                            controller.emailError.value,
                            style: const TextStyle(color: Colors.red, fontSize: 12),
                          ),
                      ],
                    )),
                    const SizedBox(height: 15),
                    // Password Field
                    Obx(() => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: controller.passwordController,
                          obscureText: controller.isPasswordHidden.value,
                          onChanged: (value) {
                            if (value.isEmpty) {
                              controller.passwordError.value = 'Password is required';
                            } else {
                              controller.passwordError.value = '';
                            }
                          },
                          decoration: InputDecoration(
                            labelText: 'Password',
                            filled: true,
                            fillColor: Colors.white,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: Colors.grey.shade400,
                                width: 1.5,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                color: TColors.secondary,
                                width: 2,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                                vertical: 16, horizontal: 20),
                            prefixIcon: Icon(Iconsax.lock),
                            suffixIcon: IconButton(
                              icon: Icon(controller.isPasswordHidden.value
                                  ? Iconsax.eye_slash
                                  : Iconsax.eye),
                              onPressed: controller.togglePasswordVisibility,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        if (controller.passwordError.isNotEmpty)
                          Text(
                            controller.passwordError.value,
                            style: const TextStyle(color: Colors.red, fontSize: 12),
                          ),
                      ],
                    )),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              // Forgot Password
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Get.lazyPut(() => ForgetController());
                    Get.to(() => ForgetView());
                  },
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(color: TColors.secondary, fontSize: 12),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Log In Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    controller.login();
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: EdgeInsets.zero,
                    elevation: 5,
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [TColors.primary, TColors.secondary],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      child: Obx(() => controller.isLoading.value
                          ? CircularProgressIndicator(color: Colors.white)
                          : const Text(
                        'Log In',
                        style: TextStyle(fontSize: 16, color: Colors.white),
                      )),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              // Sign-Up Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton(
                  onPressed: () {
                    Get.lazyPut(() => SignupController());
                    Get.to(() => SignupView());
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    side: BorderSide(color: TColors.secondary, width: 1.5),
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 14, color: TColors.secondary),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Footer Info
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Iconsax.information, color: TColors.secondary),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'Please ensure your password is kept secure. Avoid sharing it with anyone and choose a strong combination of letters, numbers, and special characters to protect your account.',
                      textAlign: TextAlign.start,
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}