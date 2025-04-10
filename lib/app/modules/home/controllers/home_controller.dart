import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  var selectedIndex = 0.obs;
  final PageController announcementsPageController = PageController();
  var currentPage = 0.obs;
  late Timer autoScrollTimer;
  var isLoading = false.obs;
  var appointments = <Appointment>[].obs;
  var timeFilter = ''.obs; // Filter for time (ጠዋት or ከሰዓት)
  var benchFilter = ''.obs; // Filter for benchName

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
    fetchDataFromDatabase(); // Fetch initial data
    startAutoScroll();
  }

  @override
  void onClose() {
    autoScrollTimer.cancel();
    announcementsPageController.dispose();
    super.onClose();
  }

  void updateSelectedIndex(int index) {
    selectedIndex.value = index;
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

  Future<void> fetchDataFromDatabase() async {
    isLoading.value = true;
    try {
      final response = await http.get(Uri.parse("http://213.55.79.158:8080/api/DailyTrial/1"));

      if (response.statusCode == 200) {
        List<Appointment> fetchedAppointments = [];
        final List<dynamic> casesMany = jsonDecode(response.body);
        print({"incoming data": casesMany});

        for (var ccase in casesMany) {
          final appointment = Appointment.fromJson(ccase);
          fetchedAppointments.add(appointment);
        }

        appointments.clear();
        appointments.addAll(fetchedAppointments);
        print('Appointments loaded: ${appointments.length}');
        timeFilter.value = ''; // Reset filters
        benchFilter.value = '';
        update(); // Force GetX to update the UI
      } else {
        throw Exception('Failed to fetch data: ${response.statusCode}');
      }
    } catch (e) {
      print('Error fetching data: $e');
      Get.snackbar(
        'Error',
        'Failed to load appointments.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Get unique time values for filter dropdown
  List<String> getUniqueTimes() {
    return ['All', ...appointments.map((a) => a.time).toSet().toList()];
  }

  // Get unique bench names for filter dropdown
  List<String> getUniqueBenches() {
    return ['All', ...appointments.map((a) => a.benchName).toSet().toList()];
  }

  // Apply filters to appointments
  List<Appointment> getFilteredAppointments() {
    var filtered = appointments.toList();
    if (timeFilter.value.isNotEmpty && timeFilter.value != 'All') {
      filtered = filtered.where((a) => a.time == timeFilter.value).toList();
    }
    if (benchFilter.value.isNotEmpty && benchFilter.value != 'All') {
      filtered = filtered.where((a) => a.benchName == benchFilter.value).toList();
    }
    return filtered;
  }
}

class Appointment {
  final String caseNo;
  final String plaintiff;
  final String defendant;
  final String reason;
  final String benchName;
  final String date;
  final String time;

  Appointment(
      this.caseNo,
      this.date, {
        this.benchName = 'No Bench Name',
        this.defendant = 'No Defendant Name',
        this.plaintiff = 'No Plaintiff Name',
        this.reason = 'No Reason',
        this.time = 'Undetermined',
      });

  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      json['CaseNumber'] ?? 'Unknown',
      json['DateAppointed'] ?? 'Unknown',
      benchName: json['Bench'] ?? 'No Bench Name',
      defendant: json['Defendant'] ?? 'No Defendant Name',
      plaintiff: json['Plaintiff'] ?? 'No Plaintiff Name',
      reason: json['AppointmentReason'] ?? 'No Reason',
      time: json['AppointmentTime'] == "0" ? "ጠዋት" : "ከሰዓት",
    );
  }
}