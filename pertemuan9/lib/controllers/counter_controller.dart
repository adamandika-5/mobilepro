import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  var counter = 0.obs;

  void onAdd() {
    counter.value++;
    update();
    _checkMultipleOfTen();
  }

  void onSubtract() {
    if (counter.value > 0) {
      counter.value--;
      update();
    }
  }

  void onReset() {
    Get.defaultDialog(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      radius: 16,
      titlePadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      contentPadding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
      cancel: OutlinedButton(
        onPressed: () {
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

  void _resetCounter() {
    counter.value = 0;
    update();
  }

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
