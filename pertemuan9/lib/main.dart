import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/counter_controller.dart';
import 'pages/counter_getbuilder_page.dart';
import 'pages/counter_obx_page.dart';

void main() {
  runApp(const MyApp());
}

/// Widget root aplikasi menggunakan [GetMaterialApp] agar fitur GetX
/// seperti navigasi, `Get.snackbar()`, dan `Get.defaultDialog()` dapat
/// berjalan tanpa memerlukan `BuildContext`.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Counter App - Pertemuan 9 (GetX)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialBinding: BindingsBuilder(() {
        Get.put(CounterController());
      }),
      home: const HomePage(),
    );
  }
}

/// Halaman utama aplikasi untuk memilih dan berpindah antara
/// Counter versi `Obx` dan Counter versi `GetBuilder`.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App - GetX'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.calculate_outlined,
                size: 64,
                color: Colors.blue,
              ),
              const SizedBox(height: 16),
              const Text(
                'Refactor Counter ke GetX',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pilih versi state management GetX yang ingin diuji:',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 32),
              // Tombol navigasi ke Counter versi Obx
              ElevatedButton.icon(
                onPressed: () => Get.to(() => const CounterObxPage()),
                icon: const Icon(Icons.bolt),
                label: const Text('Counter Versi Obx'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Tombol navigasi ke Counter versi GetBuilder
              ElevatedButton.icon(
                onPressed: () => Get.to(() => const CounterGetBuilderPage()),
                icon: const Icon(Icons.sync),
                label: const Text('Counter Versi GetBuilder'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
