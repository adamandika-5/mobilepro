import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_buttons.dart';
import '../widgets/counter_display.dart';
import 'counter_getbuilder_page.dart';

/// Halaman Counter versi pertama menggunakan `Obx` (Reactive State Management).
///
/// Perbedaan `Obx` dan `GetBuilder`:
/// - `Obx` menggunakan reactive variable `.obs` dan memperbarui UI secara otomatis
///   setiap kali nilai observable di dalamnya berubah, tanpa `setState()`.
/// - `GetBuilder` tidak menggunakan `.obs`, melainkan memperbarui UI saat
///   `update()` dipanggil secara manual dari controller.
class CounterObxPage extends StatelessWidget {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency injection GetX: mengambil instance CounterController yang ada
    // atau mendaftarkannya jika belum tersedia.
    final CounterController controller = Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - GetX (Obx)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          TextButton.icon(
            onPressed: () => Get.off(() => const CounterGetBuilderPage()),
            icon: const Icon(Icons.swap_horiz),
            label: const Text('Ke GetBuilder'),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Kartu penjelasan metode state management Obx
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.bolt, color: Colors.blue.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'Metode: GetX Reactive (Obx)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue.shade800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Obx mendengarkan reactive variable (.obs) pada '
                      'CounterController dan memperbarui tampilan secara otomatis '
                      'tanpa setState().',
                      style: TextStyle(fontSize: 13, height: 1.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // Hanya CounterDisplay yang dibungkus Obx agar rebuild efisien
              Obx(
                () => CounterDisplay(counter: controller.counter.value),
              ),
              const SizedBox(height: 40),
              CounterButtons(
                onAdd: controller.onAdd,
                onSubtract: controller.onSubtract,
                onReset: controller.onReset,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
