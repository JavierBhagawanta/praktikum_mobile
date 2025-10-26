// lib/home_page.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controller/home_controller.dart';
import 'models/car_model.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(HomeController());

    return Scaffold(
      appBar: AppBar(title: const Text('Eksplorasi & Analisis API Call')),
      body: Column(
        children: [
          // Panel Eksperimen 1: Performa & Error
          Container(
            padding: const EdgeInsets.all(12.0),
            color: Colors.grey.shade200,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.bolt, size: 18),
                      label: const Text('Fetch via HTTP'),
                      onPressed: () => controller.fetchCars(library: 'http'),
                    ),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.local_fire_department, size: 18),
                      label: const Text('Fetch via Dio'),
                      onPressed: () => controller.fetchCars(library: 'dio'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Obx(
                  () => Text(
                    controller.lastUsedLibrary.value.isEmpty
                        ? 'Klik tombol untuk memulai eksperimen'
                        : 'Hasil Terakhir: Library: ${controller.lastUsedLibrary.value} | Waktu: ${controller.lastFetchTime.value} ms',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),

          // Panel Eksperimen 2: Async Handling
          Container(
            padding: const EdgeInsets.all(12.0),
            width: double.infinity,
            color: Colors.blue.shade50,
            child: Column(
              children: [
                const Text(
                  "Eksperimen Chained Request",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed:
                          controller.fetchCarListThenDetailWithAsyncAwait,
                      child: const Text('async-await'),
                    ),
                    ElevatedButton(
                      onPressed: controller.fetchCarListThenDetailWithCallback,
                      child: const Text('.then()'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Obx(
                  () => Text(
                    controller.firstCarDetail.value,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.blue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Divider(height: 1, thickness: 1),

          // Panel Daftar Mobil
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              } else if (controller.errorMessage.value.isNotEmpty) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      'Terjadi Error:\n${controller.errorMessage.value}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red, fontSize: 16),
                    ),
                  ),
                );
              } else {
                // MULAI SALIN DARI SINI
                // MULAI GANTI DARI SINI
                return ListView.builder(
                  itemCount: controller.carList.length,
                  itemBuilder: (context, index) {
                    // Ambil data mobil saat ini dari controller
                    final CarModel car = controller.carList[index];

                    // =======================================================
                    // --- PENYESUAIAN TEMA MOBIL (JUDUL & GAMBAR) ---
                    // =======================================================

                    // 1. Buat daftar nama mobil palsu untuk ditampilkan
                    const List<String> carNames = [
                      'Toyota Avanza',
                      'Honda Brio',
                      'Mitsubishi Xpander',
                      'Suzuki Ertiga',
                      'Daihatsu Terios',
                      'Toyota Innova',
                      'Honda HR-V',
                      'Wuling Almaz',
                      'BMW 3 Series',
                      'Mercedes-Benz C-Class',
                      'Audi A4',
                      'Hyundai Creta',
                      'Kia Seltos',
                      'Mazda CX-5',
                      'Nissan Livina',
                      'Toyota Fortuner',
                      'Mitsubishi Pajero',
                      'Honda CR-V',
                      'Suzuki XL7',
                      'Daihatsu Rocky',
                    ];

                    // 2. Pilih nama mobil dari daftar secara berulang
                    //    (menggunakan modulo agar tidak error jika item lebih banyak dari nama)
                    final String carTitle = carNames[index % carNames.length];

                    // 3. Buat URL gambar mobil acak dari LoremFlickr
                    final String randomCarImageUrl =
                        "https://loremflickr.com/300/200/car,transport?random=${car.id}";

                    // 4. Buat deskripsi mobil yang relevan
                    final String carDescription =
                        "Harga sewa: Rp ${car.price.toStringAsFixed(0)} / hari";

                    // =======================================================

                    return Card(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      elevation: 3,
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(10),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: Image.network(
                            randomCarImageUrl,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const SizedBox(
                                width: 80,
                                height: 80,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.0,
                                  ),
                                ),
                              );
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return const SizedBox(
                                width: 80,
                                height: 80,
                                child: Icon(Icons.directions_car, size: 40),
                              );
                            },
                          ),
                        ),
                        // Gunakan JUDUL MOBIL yang baru
                        title: Text(
                          carTitle,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        // Gunakan DESKRIPSI MOBIL yang baru
                        subtitle: Text(carDescription),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        // Perbarui juga judul di snackbar agar konsisten
                        onTap: () => Get.snackbar(
                          'Info Mobil',
                          'Anda memilih $carTitle',
                          snackPosition: SnackPosition.BOTTOM,
                        ),
                      ),
                    );
                  },
                );
                // SELESAI MENGGANTI SAMPAI SINI
                // SELESAI SALIN SAMPAI SINI
              }
            }),
          ),
        ],
      ),
    );
  }
}
