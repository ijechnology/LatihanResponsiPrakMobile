import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:latihan_responsi_mobile/views/nav_view.dart';
import 'models/model_amiibo.dart';

void main() async {
  // Pastikan binding Flutter sudah diinisialisasi
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Inisialisasi Hive
  await Hive.initFlutter();

  // 2. Daftarkan Adapter (dari amiibo.g.dart)
  Hive.registerAdapter(
    AmiiboAdapter(),
  ); // Nama Adapter sesuai dengan yang di-generate

  // 3. Buka Box untuk Amiibo Favorites (Ini yang akan kita gunakan untuk menyimpan data)
  await Hive.openBox<Amiibo>('amiiboFavorites');
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Nitendo Amiibo App', home: NavView());
  }
}
