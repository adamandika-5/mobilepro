import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Controller GetX untuk mengelola seluruh state dan logika Counter.
///
/// Mendukung dua mekanisme pembaruan UI pada GetX:
/// 1. `Obx`: mendengarkan perubahan reactive variable `.obs` secara otomatis.
/// 2. `GetBuilder`: diperbarui secara manual melalui pemanggilan `update()`.
class CounterController extends GetxController {
  /// Reactive variable untuk menyimpan nilai counter.
  var counter = 0.obs;

  /// Menambah nilai counter sebanyak 1.
  ///
  /// Memanggil `update()` secara manual agar halaman `GetBuilder` ikut
  /// diperbarui, dan memeriksa apakah nilai mencapai kelipatan 10.
  void onAdd() {
    counter.value++;
    update();
    _checkMultipleOfTen();
  }

  /// Mengurangi nilai counter sebanyak 1.
  ///
  /// Counter tidak boleh bernilai minus: jika nilainya sudah 0,
  /// method ini tidak akan mengurangi nilai.
  void onSubtract() {
    if (counter.value > 0) {
      counter.value--;
      update();
    }
  }

  /// Menampilkan dialog konfirmasi reset tanpa menggunakan `BuildContext`.
  void onReset() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      radius: 16,
      titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      contentPadding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      cancel: OutlinedButton(
        onPressed: () {
          // Tutup dialog tanpa mengubah nilai counter.
          Get.key.currentState?.pop();
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.grey.shade700,
          side: BorderSide(color: Colors.grey.shade400),
        ),
        child: const Text('Batal'),
      ),
      confirm: ElevatedButton(
        onPressed: () {
          _resetCounter();
          Get.key.currentState?.pop();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
        ),
        child: const Text('Ya, Reset'),
      ),
    );
  }

  /// Mengembalikan nilai counter ke 0 dan memperbarui listener `GetBuilder`.
  void _resetCounter() {
    counter.value = 0;
    update();
  }

  /// Menampilkan snackbar ucapan selamat ketika counter mencapai kelipatan 10
  /// (10, 20, 30, 40, ...).
  ///
  /// Dipanggil hanya saat penambahan nilai agar tidak muncul berulang kali
  /// akibat rebuild widget, dan tidak menggunakan `BuildContext`.
  void _checkMultipleOfTen() {
    if (counter.value > 0 && counter.value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Selamat! Counter mencapai ${counter.value}',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue.shade700,
        colorText: Colors.white,
        icon: const Icon(Icons.celebration, color: Colors.white),
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        duration: const Duration(seconds: 2),
      );
    }
  }
}
