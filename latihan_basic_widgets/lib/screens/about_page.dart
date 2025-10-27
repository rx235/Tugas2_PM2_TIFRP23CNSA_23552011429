import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Tentang Aplikasi'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profile Card App',
                style: Theme.of(context).textTheme.headlineSmall),
            SizedBox(height: 12),
            Text(
              'Aplikasi sederhana untuk menampilkan kartu profil pengguna. '
              'Kamu dapat mengubah nama, email, dan nomor telepon menggunakan form di halaman utama. '
              'Aplikasi ini juga mendukung tema gelap, terang, dan otomatis mengikuti sistem.',
              style: TextStyle(fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
