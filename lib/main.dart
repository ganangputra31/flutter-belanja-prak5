import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // Mengimpor go_router
import 'pages/home_page.dart'; // Impor HomePage
import 'pages/item_page.dart'; // Impor ItemPage
import 'models/item.dart'; // Impor model Item

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Membuat objek GoRouter untuk menangani navigasi
  @override
  Widget build(BuildContext context) {
    final GoRouter _router = GoRouter(
      initialLocation: '/', // Lokasi awal aplikasi
      routes: [
        // Route untuk HomePage
        GoRoute(path: '/', builder: (context, state) => HomePage()),
        // Route untuk ItemPage dengan menerima arguments (data item)
        GoRoute(
          path: '/item',
          builder: (context, state) {
            final item =
                state.extra as Item; // Mendapatkan data item yang dikirimkan
            return ItemPage(
              item: item,
            ); // Menampilkan ItemPage dengan data item
          },
        ),
      ],
    );

    return MaterialApp.router(
      title: 'Shopping List',
      routerConfig: _router, // Menetapkan router yang telah dikonfigurasi
    );
  }
}
