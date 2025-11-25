import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:latihan_responsi_mobile/models/model_amiibo.dart';
import 'package:latihan_responsi_mobile/services/favorites_services.dart';

class DetailView extends StatelessWidget {
  final Amiibo amiibo; //tambahkan ini
  const DetailView({super.key, required this.amiibo});

  @override
  Widget build(BuildContext context) {
    final FavoriteService favoriteService =
        FavoriteService(); // Inisialisasi FavoriteService

    return Scaffold(
      appBar: AppBar(
        title: const Text('Amiibo Details'), // Judul AppBar
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context), // Tombol kembali
        ),
        actions: [
          // Ikon Favorite di AppBar (Wajib ada dan terhubung ke local storage)
          ValueListenableBuilder(
            valueListenable: Hive.box<Amiibo>('amiiboFavorites').listenable(),
            builder: (context, Box<Amiibo> box, _) {
              final isFav = box.containsKey(amiibo.head); // Cek status favorite
              return IconButton(
                icon: Icon(
                  isFav ? Icons.favorite : Icons.favorite_border,
                  color: isFav ? Colors.red : Colors.grey,
                ),
                onPressed: () {
                  favoriteService.toggleFavorite(
                    amiibo,
                  ); // Panggil fungsi toggle
                },
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Gambar Amiibo (Bagian atas)
            Center(
              child: amiibo.image.isNotEmpty
                  ? Image.network(
                      amiibo.image,
                      height: 200,
                      fit: BoxFit.contain,
                    )
                  : const Icon(Icons.image_not_supported, size: 100),
            ),
            const SizedBox(height: 16),

            // 2. Nama Amiibo
            Row(
              children: [
                Text(
                  amiibo.name,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            // 3. Detail Data (Amiibo Series, Character, Type, Head, Tail)
            const SizedBox(height: 10),
            _buildDetailRow(context, 'Amiibo Series', amiibo.amiiboSeries),
            _buildDetailRow(context, 'Character', amiibo.character),
            _buildDetailRow(context, 'Game Series', amiibo.gameSeries),
            _buildDetailRow(context, 'Type', amiibo.type),
            _buildDetailRow(context, 'Head', amiibo.head),
            _buildDetailRow(context, 'Tail', amiibo.tail),

            const SizedBox(height: 20),

            // 4. Release Dates (Tanggal Rilis)
            Text(
              'Release Dates',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(color: Colors.lightBlueAccent),
            ),
            const Divider(height: 32),

            _buildDetailRow(context, 'Australia', amiibo.auRelease ?? 'N/A'),
            _buildDetailRow(context, 'Europe', amiibo.euRelease ?? 'N/A'),
            _buildDetailRow(context, 'Japan', amiibo.jpRelease ?? 'N/A'),
            _buildDetailRow(
              context,
              'North America',
              amiibo.naRelease ?? 'N/A',
            ),
          ],
        ),
      ),
    );
  }
}

// Widget helper untuk merapikan tampilan detail
Widget _buildDetailRow(BuildContext context, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: Text(value, style: const TextStyle(color: Colors.grey)),
        ),
      ],
    ),
  );
}
