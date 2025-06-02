import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../../../routes/app_pages.dart';
import '../../../utils/constants/colors.dart';
import '../../about/views/about_view.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});
  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  String appVersion = '0.0.0 - MVP';
  String fullName = '';
  String phoneNumber = '';
  String customerId = '';

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  void _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      fullName = prefs.getString('full_name') ?? 'Mamo Mekonnen';
      phoneNumber = prefs.getString('phone_number') ?? 'No Phone';
      customerId = prefs.getString('customer_id') ?? '';
    });
  }

  void _showEditProfileSheet() {
    final formKey = GlobalKey<FormState>();
    TextEditingController nameController =
    TextEditingController(text: fullName);
    TextEditingController phoneController =
    TextEditingController(text: phoneNumber);
    TextEditingController passwordController = TextEditingController();
    TextEditingController confirmPasswordController = TextEditingController();
    RxBool obscurePassword = true.obs;
    RxBool obscureConfirmPassword = true.obs;

    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        backgroundColor: Colors.transparent,
        builder: (context) => GestureDetector(
          onTap: () {
            // Close the sheet when tapping outside
            Navigator.of(context).pop();
          },
          child: Container(
            color:
            Colors.transparent, // Transparent background to detect taps
            child: DraggableScrollableSheet(
              initialChildSize: 0.5,
              minChildSize: 0.4,
              maxChildSize: 0.95,
              builder: (_, controller) => Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.vertical(top: Radius.circular(15)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 1,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 5,
                      margin: EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    Expanded(
                      child: ListView(
                        controller: controller,
                        padding: EdgeInsets.all(20),
                        children: [
                          Text(
                            'Change Password',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: TColors.primary,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 20),
                          Form(
                            key: formKey,
                            child: Column(
                              children: [
                                _buildTextField(
                                  controller: nameController,
                                  label: 'Full Name',
                                  icon: Iconsax.user,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your name';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16),
                                _buildTextField(
                                  controller: phoneController,
                                  label: 'Phone Number',
                                  icon: Iconsax.call,
                                  keyboardType: TextInputType.phone,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Please enter your phone number';
                                    }
                                    if (!RegExp(r'^\d{10}$')
                                        .hasMatch(value)) {
                                      return 'Please enter a valid 10-digit phone number';
                                    }
                                    return null;
                                  },
                                ),
                                SizedBox(height: 16),
                                Obx(
                                      () => _buildTextField(
                                    controller: passwordController,
                                    label: 'Password',
                                    icon: Iconsax.lock,
                                    obscureText: obscurePassword.value,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        obscurePassword.value
                                            ? Iconsax.eye_slash
                                            : Iconsax.eye,
                                        color: TColors.primary,
                                      ),
                                      onPressed: () => obscurePassword
                                          .value = !obscurePassword.value,
                                    ),
                                    validator: (value) {
                                      if (value != null &&
                                          value.isNotEmpty &&
                                          value.length < 6) {
                                        return 'Password must be at least 6 characters';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                                SizedBox(height: 16),
                                Obx(
                                      () => _buildTextField(
                                    controller: confirmPasswordController,
                                    label: 'Confirm Password',
                                    icon: Iconsax.lock,
                                    obscureText:
                                    obscureConfirmPassword.value,
                                    suffixIcon: IconButton(
                                      icon: Icon(
                                        obscureConfirmPassword.value
                                            ? Iconsax.eye_slash
                                            : Iconsax.eye,
                                        color: TColors.primary,
                                      ),
                                      onPressed: () =>
                                      obscureConfirmPassword.value =
                                      !obscureConfirmPassword.value,
                                    ),
                                    validator: (value) {
                                      if (value != null &&
                                          value.isNotEmpty &&
                                          value !=
                                              passwordController.text) {
                                        return 'Passwords do not match';
                                      }
                                      return null;
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 24),
                          ElevatedButton(
                            onPressed: () async {
                              if (formKey.currentState!.validate()) {
                                await _updateProfile(
                                  nameController.text,
                                  phoneController.text,
                                  passwordController.text.isNotEmpty
                                      ? passwordController.text
                                      : null,
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: TColors.primary,
                              padding: EdgeInsets.symmetric(
                                  vertical: 16, horizontal: 32),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 5,
                            ),
                            child: Text(
                              'Save Changes',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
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
        ));
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    bool obscureText = false,
    Widget? suffixIcon,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: TColors.primary),
        suffixIcon: suffixIcon,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: TColors.primary, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
      ),
      validator: validator,
    );
  }

  Future<void> _updateProfile(
      String newName, String newPhone, String? newPassword) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('token') ?? '';

      Map<String, dynamic> body = {
        'full_name': newName,
        'phone_number': newPhone,
      };
      if (newPassword != null) {
        body['password'] = newPassword;
      }

      final response = await http.put(
        Uri.parse(
            'http://192.168.1.42:3000/api/customer-accounts/update/$customerId'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        await prefs.setString('full_name', newName);
        await prefs.setString('phone_number', newPhone);

        setState(() {
          fullName = newName;
          phoneNumber = newPhone;
        });

        Get.back();
        Get.snackbar(
          'Success',
          'Profile updated successfully',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.TOP,
        );
      } else {
        Get.snackbar(
          'Error',
          'Failed to update profile',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        'An error occurred: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  void _showLogoutConfirmation() {
    Get.defaultDialog(
      title: "Confirm Logout",
      titleStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.redAccent,
      ),
      middleText: "Are you sure you want to log out?",
      middleTextStyle: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: Colors.black87,
      ),
      backgroundColor: Colors.white,
      radius: 12,
      contentPadding: const EdgeInsets.all(16),
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            ElevatedButton(
              onPressed: () {
                Get.back();
                Get.snackbar(
                  'Cancelled',
                  'Logout cancelled.',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.orange,
                  colorText: Colors.white,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey.shade300,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text(
                "No, Cancel",
                style: TextStyle(fontSize: 16, color: Colors.black),
              ),
            ),
            SizedBox(width: 20),
            ElevatedButton(
              onPressed: () {
                Get.back();
                _logout();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: const Text(
                "Yes, Logout",
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showLanguageSelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            Navigator.of(context).pop(); // Dismiss the sheet
          },
          child: GestureDetector(
            onTap: () {}, // Prevent tap inside the sheet from closing it
            child: DraggableScrollableSheet(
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
            ),
          ),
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
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.only(left: 20.0, top: 100, right: 20),
        children: [
          _buildProfileSection(),
          const SizedBox(height: 20),
          _buildListTile(
            icon: Iconsax.password_check,
            text: 'Change Password',
            onTap: _showEditProfileSheet,
          ),
          const SizedBox(height: 10),
          _buildListTile(
            icon: Iconsax.language_circle,
            text: 'Language',
            onTap: () => _showLanguageSelection(context),
          ),
          const SizedBox(height: 10),
          _buildListTile(
            icon: Iconsax.document_text,
            text: 'Terms and Conditions',
            onTap: () {
              //Get.to(TermsandconditionView());
            },
          ),
          const SizedBox(height: 10),
          _buildListTile(
            icon: Iconsax.security_safe,
            text: 'Privacy Policy',
            onTap: () {
              //Get.to(PrivacypolicyView());
            },
          ),
          const SizedBox(height: 10),
          _buildListTile(
            icon: Iconsax.info_circle,
            text: 'About Us',
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => AboutView(),
              );
            },
          ),
          const SizedBox(height: 10),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.red.shade50,
              child: const Icon(Iconsax.logout, color: Colors.red),
            ),
            title: Text(
              'Logout'.tr,
              style: const TextStyle(
                color: Colors.red,
                fontSize: 16,
              ),
            ),
            onTap: _showLogoutConfirmation,
          ),
          const SizedBox(height: 180),
          Align(
            alignment: Alignment.bottomCenter,
            child: Text(
              'Version $appVersion',
              style: const TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blueAccent.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fullName,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                phoneNumber,
                style: const TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  ListTile _buildListTile({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color textColor = Colors.black,
    Color iconColor = TColors.primary,
  }) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.grey.withOpacity(0.3),
        child: Icon(icon, color: iconColor),
      ),
      title: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 16,
        ),
      ),
      trailing: Icon(Iconsax.arrow_right_4, color: Colors.blueGrey),
      onTap: onTap,
    );
  }

  void _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('access_token');
    await prefs.remove('customer_id');
    await prefs.remove('full_name');
    await prefs.remove('phone_number');
    Get.offAllNamed(Routes.LOGIN);
  }
}
