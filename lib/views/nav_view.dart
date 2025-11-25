import 'package:flutter/material.dart';
import 'package:latihan_responsi_mobile/views/favorite_view.dart';
import 'package:latihan_responsi_mobile/views/home_view.dart';

class NavView extends StatefulWidget {
  const NavView({super.key});

  @override
  State<NavView> createState() => _NavViewState();
}

class _NavViewState extends State<NavView> {
  int _currentIndex = 0;

  // Daftar layar yang akan ditampilkan saat Bottom Nav diklik
  final List<Widget> _screens = [const HomeView(), const FavoriteView()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Body akan menampilkan screen yang dipilih
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
