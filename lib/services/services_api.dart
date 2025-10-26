// lib/services/api_service.dart

import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:dio/dio.dart';

// Pastikan URL ini sudah BENAR kembali
const String apiUrl = "https://dummyjson.com/products";

class ApiService {
  final Dio _dio;

  ApiService() : _dio = Dio() {
    _dio.interceptors.add(LogInterceptor(
      requestHeader: true,
      requestBody: true,
      responseHeader: true,
      responseBody: true,
      error: true,
    ));
  }

  // METODE 1: Menggunakan package 'http'
  Future<List<dynamic>> fetchCarsWithHttp() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['products'];
      } else {
        throw Exception('HTTP Error: Status Code ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('HTTP Request Failed: $e');
    }
  }

  // METODE 2: Menggunakan package 'dio'
  Future<List<dynamic>> fetchCarsWithDio() async {
    try {
      final response = await _dio.get(apiUrl);
      if (response.statusCode == 200) {
        return response.data['products'];
      } else {
        throw Exception('Dio Error: Status Code ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Dio Request Failed: ${e.message}');
    }
  }
  
  // METODE 3: Mengambil detail satu mobil berdasarkan ID
  Future<Map<String, dynamic>> fetchCarDetail(int carId) async {
    final String detailUrl = "https://dummyjson.com/products/$carId";
    try {
      final response = await _dio.get(detailUrl);
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception('Gagal memuat detail mobil: ${response.statusCode}');
      }
    } on DioException catch (e) {
      throw Exception('Gagal memuat detail mobil: ${e.message}');
    }
  }
}