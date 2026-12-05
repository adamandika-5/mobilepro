import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/pengaturan_controller.dart';

class PengaturanPage extends GetView<PengaturanController> {
  const PengaturanPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Obx(
              () => SwitchListTile(
                secondary: Icon(
                  controller.isDarkMode.value
                      ? Icons.dark_mode_rounded
                      : Icons.light_mode_rounded,
                  color: colorScheme.primary,
                ),
                title: const Text(
                  'Mode Gelap',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  controller.isDarkMode.value
                      ? 'Tema gelap aktif (tersimpan di GetStorage)'
                      : 'Tema terang aktif (tersimpan di GetStorage)',
                ),
                value: controller.isDarkMode.value,
                onChanged: controller.toggleDarkMode,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              'Preferensi Mode Gelap akan tetap tersimpan meskipun aplikasi ditutup dan dibuka kembali.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
