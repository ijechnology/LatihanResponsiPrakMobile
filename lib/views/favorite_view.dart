import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:latihan_responsi_mobile/models/model_amiibo.dart';
import 'package:latihan_responsi_mobile/views/detail_view.dart';

import '../services/favorites_services.dart';

class FavoriteView extends StatelessWidget {
  const FavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    final FavoriteService favoriteService = FavoriteService();

    return Scaffold(
      appBar: AppBar(title: Text('Favorites'), centerTitle: true),
      body: ValueListenableBuilder(
        valueListenable: Hive.box<Amiibo>('amiiboFavorites').listenable(),
        builder: (context, Box<Amiibo> box, _) {
          // Mengambil semua item dari box Hive sebagai List
          final favorites = box.values.toList();

          if (favorites.isEmpty) {
            return const Center(
              child: Text('Tidak ada Amiibo favorit yang tersimpan.'),
            );
          }

          // Menampilkan List data favorite
          return ListView.builder(
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final amiibo = favorites[index];
              // FITUR SWIPE TO DELETE (Dismissible)
              // Favorite bisa dihapus dengan cara swipe ke kiri atau ke kanan
              return Dismissible(
                key: Key(amiibo.head), // Kunci unik untuk dismissible
                direction: DismissDirection
                    .endToStart, // Hanya swipe ke kiri (endToStart)
                // Background yang ditampilkan saat item di-swipe
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: const Icon(
                    Icons.delete,
                    color: Colors.white,
                    size: 32,
                  ),
                ),

                // Logika ketika item di-swipe dan dilepas
                onDismissed: (direction) {
                  // Hapus dari Hive menggunakan key (amiibo.head)
                  favoriteService.removeFavorite(amiibo.head);

                  // Terdapat snackbar ketika item sudah dihapus
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${amiibo.name} removed from favorites'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },

                // Tampilan item list favorite (menggunakan Card seperti di Home Screen)
                child: Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  elevation: 2,
                  child: ListTile(
                    onTap: () {
                      // Navigasi ke Detail Screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (c) => DetailView(amiibo: amiibo),
                        ),
                      );
                    },
                    leading: amiibo.image.isNotEmpty
                        ? Image.network(
                            amiibo.image,
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          )
                        : const Icon(Icons.image_not_supported),
                    title: Text(amiibo.name),
                    subtitle: Text(amiibo.gameSeries),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
