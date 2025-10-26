import 'package:flutter/material.dart';

// Hapus StatefulWidget dan ubah menjadi StatelessWidget yang lebih simpel untuk halaman detail ini.
// Kita akan fokus pada menampilkan data dan Hero animation.
// Jika Anda ingin tetap menggunakan animasi eksplisit, biarkan sebagai StatefulWidget.
// Di sini saya ubah agar lebih fokus ke materi data.
class AnimationPage extends StatelessWidget {
  // 1. Deklarasikan variabel untuk menampung data mobil.
  // Map<String, dynamic> adalah tipe data yang kita dapat dari JSON.
  final Map<String, dynamic> carData;

  // 2. Perbarui konstruktor untuk menerima data ini.
  // 'required' berarti data ini wajib diisi saat membuat halaman ini.
  const AnimationPage({super.key, required this.carData});

  @override
  Widget build(BuildContext context) {
    // 3. Ambil detail mobil dari variabel carData
    final String carName = carData['title'];
    final String carDescription = carData['description'];
    final int carPrice = carData['price'];
    final String carImageUrl = carData['images'][0]; // Ambil gambar pertama yang resolusinya lebih besar
    final double carRating = carData['rating'];

    return Scaffold(
      appBar: AppBar(
        // Gunakan nama mobil sebagai judul
        title: Text(carName),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 4. Inilah inti dari Hero Animation.
            // Tag-nya HARUS SAMA PERSIS dengan yang ada di HomePage.
            Center(
              child: Hero(
                tag: 'carImage_${carData['id']}', // Gunakan ID unik dari mobil
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.network(
                    carImageUrl,
                    fit: BoxFit.cover,
                    height: 250,
                    width: double.infinity, // Memenuhi lebar
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // 5. Tampilkan detail mobil lainnya
            Text(
              carName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 20),
                const SizedBox(width: 4),
                Text(
                  '$carRating / 5.0',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Deskripsi',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              carDescription,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            // Card untuk harga dan tombol sewa
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Harga Sewa', style: TextStyle(color: Colors.grey.shade600)),
                        Text(
                          'Rp $carPrice / hari',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton.icon(
                      onPressed: () {
                        // Aksi untuk tombol sewa
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Anda menyewa $carName!')),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart_checkout),
                      label: const Text('Sewa Sekarang'),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}