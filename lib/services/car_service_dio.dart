import 'package:dio/dio.dart';

class CarServiceDio {
  final Dio _dio = Dio(BaseOptions(baseUrl: "https://api.api-ninjas.com/v1/carmakes"));

  Future<List<dynamic>> fetchCars() async {
    try {
      final response = await _dio.get("/posts");
      return response.data;
    } catch (e) {
      throw Exception("Gagal memuat data mobil via Dio: $e");
    }
  }
}
