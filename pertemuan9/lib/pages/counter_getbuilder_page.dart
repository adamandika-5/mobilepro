import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_buttons.dart';
import '../widgets/counter_display.dart';
import 'counter_obx_page.dart';

/// Halaman Counter versi kedua menggunakan `GetBuilder` (Simple State Management).
///
/// Perbedaan Obx dan GetBuilder:
/// - Obx menggunakan reactive variable `.obs` dan memperbarui UI secara otomatis.
/// - GetBuilder menggunakan `update()` yang dipanggil secara manual dari controller.
class CounterGetBuilderPage extends StatelessWidget {
  const CounterGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Memastikan CounterController sudah terdaftar di GetX dependency container.
    final CounterController controller = Get.put(CounterController());

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter - GetX (GetBuilder)'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          TextButton.icon(
            onPressed: () => Get.off(() => const CounterObxPage()),
            icon: const Icon(Icons.swap_horiz),
            label: const Text('Ke Obx'),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Kartu penjelasan metode state management GetBuilder
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade200),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.sync, color: Colors.teal.shade700),
                        const SizedBox(width: 8),
                        Text(
                          'Metode: GetX Simple State (GetBuilder)',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.teal.shade800,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'GetBuilder tidak memakai stream reaktif; UI hanya diperbarui '
                      'saat CounterController memanggil update() secara manual.',
                      style: TextStyle(fontSize: 13, height: 1.4),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              // UI hanya diperbarui melalui mekanisme GetBuilder saat update() dipanggil.
              GetBuilder<CounterController>(
                builder: (ctrl) => CounterDisplay(counter: ctrl.counter.value),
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
