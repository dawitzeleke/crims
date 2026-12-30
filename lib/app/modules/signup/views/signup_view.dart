import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import '../../../utils/constants/colors.dart';
import '../controllers/signup_controller.dart';

class SignupView extends GetView<SignupController> {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.grey[100],
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Iconsax.message_question, color: TColors.secondary),
            onPressed: controller.showHelpToast,
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/logos/backcopyflip.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Align(
          alignment: Alignment.topCenter,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Column(
                  children: [
                    Image.asset(
                      'assets/logos/logo.png',
                      height: 290,
                    ),
                    const SizedBox(height: 0),
                  ],
                ),
                const SizedBox(height: 0),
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
                      // First Name
                      Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: controller.firstNameController,
                            decoration: InputDecoration(
                              labelText: 'First Name',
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
                              prefixIcon: Icon(Iconsax.user),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (controller.firstNameError.isNotEmpty)
                            Text(
                              controller.firstNameError.value,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12),
                            ),
                          const SizedBox(height: 10),
                        ],
                      )),
                      // Middle Name (Optional)
                      Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: controller.middleNameController,
                            decoration: InputDecoration(
                              labelText: 'Middle Name (Optional)',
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
                              prefixIcon: Icon(Iconsax.user),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (controller.middleNameError.isNotEmpty)
                            Text(
                              controller.middleNameError.value,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12),
                            ),
                          const SizedBox(height: 10),
                        ],
                      )),
                      // Last Name
                      Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: controller.lastNameController,
                            decoration: InputDecoration(
                              labelText: 'Last Name',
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
                              prefixIcon: Icon(Iconsax.user),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (controller.lastNameError.isNotEmpty)
                            Text(
                              controller.lastNameError.value,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12),
                            ),
                          const SizedBox(height: 10),
                        ],
                      )),
                      // Email
                      Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: controller.emailController,
                            keyboardType: TextInputType.emailAddress,
                            onChanged: (_) => controller.validateContact(),
                            decoration: InputDecoration(
                              labelText: 'Email',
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
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12),
                            ),
                          const SizedBox(height: 10),
                        ],
                      )),
                      // Phone
                      Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: controller.phoneController,
                            keyboardType: TextInputType.phone,
                            onChanged: (_) => controller.validateContact(),
                            decoration: InputDecoration(
                              labelText: 'Phone Number',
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
                              prefixIcon: Icon(Iconsax.call),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (controller.phoneError.isNotEmpty)
                            Text(
                              controller.phoneError.value,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12),
                            ),
                          const SizedBox(height: 10),
                        ],
                      )),
                      // National ID (Optional)
                      TextField(
                        controller: controller.nationalIdController,
                        decoration: InputDecoration(
                          labelText: 'National ID (Optional)',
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
                          prefixIcon: const Icon(Iconsax.personalcard),
                        ),
                      ),
                      const SizedBox(height: 18),
                      // Password
                      Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: controller.passwordController,
                            obscureText: controller.isPasswordHidden.value,
                            onChanged: (value) {
                              final passwordRegex = RegExp(
                                  r'^(?=.*[A-Z])(?=.*[0-9])(?=.*[!@#\$%^&*\(\)_+\-=\[\]{};:\",<>\.\?/`~|]).{8,}$');
                              if (!passwordRegex.hasMatch(value)) {
                                controller.passwordError.value =
                                'Password must be at least 8 characters, contain one uppercase letter, one number, and one special character';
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
                                icon: Icon(
                                    controller.isPasswordHidden.value
                                        ? Iconsax.eye_slash
                                        : Iconsax.eye),
                                onPressed:
                                controller.togglePasswordVisibility,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (controller.passwordError.isNotEmpty)
                            Text(
                              controller.passwordError.value,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12),
                            ),
                          const SizedBox(height: 10),
                        ],
                      )),
                      // Confirm Password
                      Obx(() => Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: controller.confirmPasswordController,
                            obscureText:
                            controller.isConfirmPasswordHidden.value,
                            onChanged: (value) {
                              if (value != controller.passwordController.text) {
                                controller.confirmPasswordError.value =
                                'Passwords do not match';
                              } else {
                                controller.confirmPasswordError.value = '';
                              }
                            },
                            decoration: InputDecoration(
                              labelText: 'Confirm Password',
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
                                icon: Icon(
                                    controller.isConfirmPasswordHidden.value
                                        ? Iconsax.eye_slash
                                        : Iconsax.eye),
                                onPressed: controller
                                    .toggleConfirmPasswordVisibility,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          if (controller.confirmPasswordError.isNotEmpty)
                            Text(
                              controller.confirmPasswordError.value,
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 12),
                            ),
                          const SizedBox(height: 20),
                        ],
                      )),
                      // Sign Up Button
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            controller.signUp();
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
                                  ? CircularProgressIndicator(
                                color: Colors.white,
                              )
                                  : const Text(
                                'Sign Up',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              )),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}