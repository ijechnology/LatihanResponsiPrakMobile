import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:latihan_responsi_mobile/views/detail_view.dart';
import '../models/model_amiibo.dart';
import '../services/amiibo_service.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late Future<List<Amiibo>> _amiiboFuture;
  final AmiiboService _amiiboService = AmiiboService();

  @override
  void initState() {
    super.initState();
    // Panggil API saat screen pertama kali dimuat
    _amiiboFuture = _amiiboService.fetchAllAmiibos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Nitendo Amiibo List'), centerTitle: true),
      body: FutureBuilder<List<Amiibo>>(
        future: _amiiboFuture,
        builder: (context, snapshot) {
          // 1. Loading State
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child:
                  CircularProgressIndicator(), // Menampilkan loading indicator
            );
          }

          // 2. Error State
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          // 3. Data Loaded State
          if (snapshot.hasData) {
            final amiibos = snapshot.data!;

            // Menampilkan List Amiibo
            return ListView.builder(
              itemCount: amiibos.length,
              itemBuilder: (context, index) {
                final amiibo = amiibos[index];

                // Widget untuk menampilkan tiap item list
                return AmiiboListItem(amiibo: amiibo);
              },
            );
          }

          // Default jika tidak ada data/error
          return Center(child: Text('Tidak ada data Amiibo.'));
        },
      ),
    );
  }
}

class AmiiboListItem extends StatelessWidget {
  final Amiibo amiibo;
  const AmiiboListItem({required this.amiibo, super.key});

  @override
  Widget build(BuildContext context) {
    // [cite: 47] Ketika salah satu item diklik akan mengarah ke DetailScreen
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ), // Beri margin antar Card
      elevation: 4, // Beri sedikit bayangan (efek 3D)
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ), // Sudut membulat
      child: InkWell(
        onTap: () {
          // Navigasi ke Detail Screen
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => DetailView(amiibo: amiibo)),
          );
        },
        // Mengganti ListTile dengan Padding + Row/Column untuk kontrol tata letak yang lebih baik
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              // 1. Gambar
              ClipRRect(
                // Untuk sudut gambar yang membulat
                borderRadius: BorderRadius.circular(8.0),
                child: amiibo.image.isNotEmpty
                    ? Image.network(
                        amiibo.image,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.image_not_supported, size: 60),
              ),
              const SizedBox(width: 12),

              // 2. Detail Teks (Name dan GameSeries)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      amiibo.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      amiibo.gameSeries,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),

              // 3. Ikon Favorite (Trailing)
              ValueListenableBuilder(
                valueListenable: Hive.box<Amiibo>(
                  'amiiboFavorites',
                ).listenable(),
                builder: (context, Box<Amiibo> box, _) {
                  final isFav = box.containsKey(amiibo.head);

                  return IconButton(
                    icon: Icon(
                      isFav ? Icons.favorite : Icons.favorite_border,
                      color: isFav ? Colors.red : Colors.grey,
                      size: 28,
                    ),
                    onPressed: () {
                      if (isFav) {
                        box.delete(amiibo.head);
                      } else {
                        box.put(amiibo.head, amiibo);
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
