import 'package:hive/hive.dart';

part 'model_amiibo.g.dart'; // file yang akan di-generate oleh build_runner

@HiveType(typeId: 0)
class Amiibo {
  @HiveField(0)
  final String amiiboSeries;

  @HiveField(1)
  final String character;

  @HiveField(2)
  final String gameSeries;

  @HiveField(3)
  final String image; // URL gambar

  @HiveField(4)
  final String name;

  @HiveField(5)
  final String type;

  @HiveField(6)
  final String head; // digunakan sebagai ID unik

  @HiveField(7)
  final String tail;

  // Amiibo Release Dates
  @HiveField(8)
  final String? auRelease;
  @HiveField(9)
  final String? euRelease;
  @HiveField(10)
  final String? jpRelease;
  @HiveField(11)
  final String? naRelease;

  Amiibo({
    required this.amiiboSeries,
    required this.character,
    required this.gameSeries,
    required this.image,
    required this.name,
    required this.type,
    required this.head,
    required this.tail,
    this.auRelease,
    this.euRelease,
    this.jpRelease,
    this.naRelease,
  });

  // Factory constructor untuk mengkonversi JSON (dari API) ke objek Amiibo
  factory Amiibo.fromJson(Map<String, dynamic> json) {
    final Map<String, dynamic>? releaseDates = json['release'];

    return Amiibo(
      amiiboSeries: json['amiiboSeries'] ?? '',
      character: json['character'] ?? '',
      gameSeries: json['gameSeries'] ?? '',
      image: json['image'] ?? '',
      name: json['name'] ?? '',
      type: json['type'] ?? '',
      head: json['head'] ?? '',
      tail: json['tail'] ?? '',
      // Parsing tanggal rilis (Release Dates)
      auRelease: releaseDates?['au'],
      euRelease: releaseDates?['eu'],
      jpRelease: releaseDates?['jp'],
      naRelease: releaseDates?['na'],
    );
  }
}



// flutter packages pub run build_runner build --delete-conflicting-outputs