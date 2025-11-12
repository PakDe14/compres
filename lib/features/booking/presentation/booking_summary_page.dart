import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cafe_cintanya_disini/core/theme/app_colors.dart';

class BookingSummaryPage extends StatelessWidget {
  final Map<String, dynamic> data;
  const BookingSummaryPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final table = data['table'];
    final date = data['date'];
    final time = data['time'];
    final guests = data['guests'];

    return Scaffold(
      appBar: AppBar(title: const Text("Konfirmasi Pemesanan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Detail Pemesanan",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Text("Nomor Meja : $table"),
            Text("Tanggal : ${date.day}-${date.month}-${date.year}"),
            Text("Jam : ${time.format(context)}"),
            Text("Jumlah Tamu : $guests"),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Pemesanan berhasil dibuat!')),
                  );
                  context.go('/home');
                },
                icon: const Icon(Icons.check),
                label: const Text("Konfirmasi Pemesanan"),
                style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary),
              ),
            )
          ],
        ),
      ),
    );
  }
}
