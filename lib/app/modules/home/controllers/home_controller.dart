import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  final PageController announcementsPageController = PageController();
  var currentPage = 0.obs;
  late Timer autoScrollTimer;

  // Case Tracking Variables
  final selectedOption = ''.obs;
  final inputController = TextEditingController();
  final showResult = false.obs;
  final results = <Map<String, dynamic>>[].obs;
  var isLoading = false.obs;

  List<String> announcements = [
    'Public Hearing Scheduled',
    'Citizen Feedback Initiative',
    'New Case Procedures',
    'Legal Training Session',
    'Case Updates',
  ];

  @override
  void onInit() {
    super.onInit();
    startAutoScroll();
  }

  @override
  void onClose() {
    autoScrollTimer.cancel();
    announcementsPageController.dispose();
    inputController.dispose();
    super.onClose();
  }

  void startAutoScroll() {
    autoScrollTimer = Timer.periodic(Duration(seconds: 3), (timer) {
      if (announcementsPageController.hasClients) {
        int nextPage = (currentPage.value + 1) % announcements.length;
        announcementsPageController.animateToPage(
          nextPage,
          duration: Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
        currentPage.value = nextPage;
      }
    });
  }

  // Case Tracking Methods
  void onOptionSelected(String? value) {
    selectedOption.value = value ?? '';
    inputController.clear();
    showResult.value = false;
    results.clear();
  }

  bool isInputValid() {
    if (selectedOption.value.isEmpty) return false;
    return inputController.text.isNotEmpty;
  }

  void onSearch() async {
    if (isInputValid()) {
      isLoading.value = true;
      await fetchResults();
      isLoading.value = false;
      if (results.isNotEmpty) {
        showResult.value = true;
      } else {
        Get.snackbar('No Results', 'No cases found for the provided input.');
      }
    } else {
      Get.snackbar('Invalid Input',
          'Please select an option and enter valid information.');
    }
  }

  void resetSearch() {
    selectedOption.value = '';
    inputController.clear();
    showResult.value = false;
    results.clear();
  }

  Future<void> fetchResults() async {
    String uri = "";
    switch (selectedOption.value) {
      case 'Unique Case Number':
        uri = inputController.text.length > 8
            ? "caseNumber=${inputController.text}"
            : "caseNumber=00/0001/${inputController.text}";
        break;
      case 'By Plaintiff Name':
        uri = "caseNumber=&plaintiff=${inputController.text}&defendant=";
        break;
      case 'By Defendant Name':
        uri = "caseNumber=&plaintiff=&defendant=${inputController.text}";
        break;
    }

    try {
      final response =
      await http.get(Uri.parse("http://213.55.79.158:8080/api/SearchCase?$uri"));

      if (response.statusCode == 200) {
        final myResponse = jsonDecode(response.body);
        results.clear();

        if (myResponse is List) {
          final List<dynamic> casesMany = myResponse;
          for (var ccase in casesMany) {
            final caseData = _parseCase(ccase);
            results.add(caseData);
          }
          results.value = results.reversed.toList();
        } else if (myResponse is Map<String, dynamic>) {
          final caseData = _parseCase(myResponse);
          results.add(caseData);
        }
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching cases: $e');
      Get.snackbar('Error', 'Failed to fetch case data. Please try again.');
    }
  }

  Map<String, dynamic> _parseCase(Map<String, dynamic> json) {
    final appointmentDetails = (json['AppointmentDetails'] as List<dynamic>? ?? [])
        .map((detail) => {
      'reason': detail['AppointmentReason'] ?? 'No Reason',
      'date': detail['DateAppointed'] ?? 'N/A',
      'time': detail['AppointmentTime'] == "0" ? "ጠዋት" : "ከሰዓት",
      'count': detail['AppointCountNumber'].toString(),
    })
        .toList();

    return {
      'caseNumber': json['CaseNumber'] ?? 'Unknown',
      'plaintiff': json['Plaintiff'] ?? 'No Plaintiff Name',
      'defendant': json['Defendant'] ?? 'No Defendant Name',
      'bench': json['Bench'] ?? 'No Bench Name',
      'whoWon': json['WhoWon'] ?? 'N/A',
      'dateResolved': json['DateResolved'] ?? 'N/A',
      'decisionCompared': json['DecisionCompared'] ?? 'አልተገለፀም',
      'appointmentDetails': appointmentDetails,
    };
  }
}