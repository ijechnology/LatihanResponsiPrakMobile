import 'package:hive_flutter/hive_flutter.dart';
import '../models/model_amiibo.dart';

class FavoriteService {
  // Ambil Box Hive yang sudah kita buka di main.dart
  final Box<Amiibo> _favoriteBox = Hive.box<Amiibo>('amiiboFavorites');

  // 1. Mendapatkan semua item Favorite
  List<Amiibo> getFavorites() {
    return _favoriteBox.values.toList();
  }

  // 2. Mengecek apakah item sudah difavoritkan
  bool isFavorite(Amiibo amiibo) {
    // Kita gunakan 'head' sebagai kunci unik untuk mengidentifikasi Amiibo
    return _favoriteBox.containsKey(amiibo.head);
  }

  // 3. Menambah/Menghapus item Favorite
  void toggleFavorite(Amiibo amiibo) {
    if (isFavorite(amiibo)) {
      // Jika sudah ada, hapus
      _favoriteBox.delete(amiibo.head);
      print('${amiibo.name} dihapus dari favorites');
    } else {
      // Jika belum ada, tambah (menggunakan 'head' sebagai key)
      _favoriteBox.put(amiibo.head, amiibo);
      print('${amiibo.name} ditambahkan ke favorites');
    }
  }

  // 4. Menghapus satu item (digunakan di Favorite Screen)
  void removeFavorite(String amiiboKey) {
    _favoriteBox.delete(amiiboKey);
  }
}
