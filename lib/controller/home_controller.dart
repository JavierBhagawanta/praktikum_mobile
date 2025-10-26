// lib/controllers/home_controller.dart

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:flutter_application_1/services/services_api.dart';
import '/models/car_model.dart';

class HomeController extends GetxController {
  final ApiService apiService = ApiService();

  // --- States for UI ---
  var carList = <CarModel>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  
  // --- States for Performance Experiment ---
  var lastFetchTime = 0.obs;
  var lastUsedLibrary = ''.obs;

  // --- States for Async Handling Experiment ---
  var firstCarDetail = 'Hasil chained request akan tampil di sini'.obs;

  @override
  void onInit() {
    super.onInit();
    fetchCars(library: 'http');
  }

  // --- Logic for Performance & Error Handling Experiment ---
  void fetchCars({required String library}) async {
    final stopwatch = Stopwatch()..start();
    try {
      isLoading(true);
      errorMessage('');
      carList.clear();

      List<dynamic> rawData;
      if (library == 'http') {
        lastUsedLibrary.value = 'HTTP';
        rawData = await apiService.fetchCarsWithHttp();
      } else {
        lastUsedLibrary.value = 'Dio';
        rawData = await apiService.fetchCarsWithDio();
      }

      carList.value = rawData.map((car) => CarModel.fromJson(car)).toList();
    } catch (e) {
      errorMessage.value = e.toString();
    } finally {
      stopwatch.stop();
      lastFetchTime.value = stopwatch.elapsedMilliseconds;
      isLoading(false);
      debugPrint('Library: ${lastUsedLibrary.value}, Waktu: ${lastFetchTime.value} ms, Error: ${errorMessage.value}');
    }
  }

  // --- Logic for Async Handling Experiment ---
  
  // IMPLEMENTASI 1: async-await
  void fetchCarListThenDetailWithAsyncAwait() async {
    debugPrint("\n--- Memulai Chained Request dengan async-await ---");
    firstCarDetail.value = 'Loading detail...';
    try {
      final List<dynamic> carListData = await apiService.fetchCarsWithDio();
      debugPrint("1. Daftar mobil berhasil didapat (async-await).");

      if (carListData.isNotEmpty) {
        final int firstCarId = carListData[0]['id'];
        final Map<String, dynamic> detailData = await apiService.fetchCarDetail(firstCarId);
        debugPrint("2. Detail mobil pertama (ID: $firstCarId) berhasil didapat (async-await).");
        firstCarDetail.value = "Detail Mobil Pertama: ${detailData['title']} - Stok: ${detailData['stock']}";
      } else {
        firstCarDetail.value = 'Daftar mobil kosong.';
      }
    } catch (e) {
      firstCarDetail.value = 'Error saat chained request: $e';
    }
  }

  // IMPLEMENTASI 2: .then() callback
  void fetchCarListThenDetailWithCallback() {
    debugPrint("\n--- Memulai Chained Request dengan .then() callback ---");
    firstCarDetail.value = 'Loading detail...';

    apiService.fetchCarsWithDio().then((carListData) {
      debugPrint("1. Daftar mobil berhasil didapat (.then).");
      if (carListData.isNotEmpty) {
        final int firstCarId = carListData[0]['id'];
        apiService.fetchCarDetail(firstCarId).then((detailData) {
          debugPrint("2. Detail mobil pertama (ID: $firstCarId) berhasil didapat (.then).");
          firstCarDetail.value = "Detail Mobil Pertama: ${detailData['title']} - Stok: ${detailData['stock']}";
        }).catchError((error) {
          firstCarDetail.value = 'Error saat mengambil detail: $error';
        });
      } else {
        firstCarDetail.value = 'Daftar mobil kosong.';
      }
    }).catchError((error) {
      firstCarDetail.value = 'Error saat mengambil daftar mobil: $error';
    });
  }
}