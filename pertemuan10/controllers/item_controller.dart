import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ItemModel {
  final String nama;
  final String deskripsi;
  final IconData ikon;

  const ItemModel({
    required this.nama,
    required this.deskripsi,
    required this.ikon,
  });
}

class ItemController extends GetxController {
  final items = <ItemModel>[
    const ItemModel(
      nama: 'Flutter SDK',
      deskripsi:
          'Framework UI open-source dari Google untuk membangun aplikasi Android, iOS, web, dan desktop dari satu basis kode.',
      ikon: Icons.flutter_dash,
    ),
    const ItemModel(
      nama: 'GetX Navigation',
      deskripsi:
          'Solusi navigasi ringan tanpa memerlukan BuildContext dengan dukungan named route, arguments, dan transisi halaman.',
      ikon: Icons.route,
    ),
    const ItemModel(
      nama: 'Dependency Injection',
      deskripsi:
          'Mengelola siklus hidup controller secara otomatis menggunakan Bindings agar kode lebih terstruktur dan hemat memori.',
      ikon: Icons.hub,
    ),
    const ItemModel(
      nama: 'GetStorage',
      deskripsi:
          'Penyimpanan lokal key-value yang cepat dan sinkron untuk menyimpan preferensi pengguna seperti Mode Gelap.',
      ikon: Icons.storage,
    ),
    const ItemModel(
      nama: 'Material Design 3',
      deskripsi:
          'Sistem desain modern dengan dukungan palet warna dinamis, komponen adaptif, serta tema terang dan gelap.',
      ikon: Icons.palette,
    ),
    const ItemModel(
      nama: 'State Management',
      deskripsi:
          'Pendekatan reaktif menggunakan Rx dan Obx untuk memperbarui tampilan UI secara otomatis ketika data berubah.',
      ikon: Icons.sync,
    ),
  ].obs;
}
