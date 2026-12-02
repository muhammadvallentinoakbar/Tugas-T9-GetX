import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/counter_controller.dart';
import 'pages/counter_getbuilder_page.dart';
import 'pages/counter_obx_page.dart';

void main() {
  runApp(const MyApp());
}

/// Root aplikasi yang menggunakan GetMaterialApp agar fitur GetX seperti
/// Get.snackbar(), Get.defaultDialog(), dan Get.back() berjalan tanpa BuildContext.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Tugas Praktikum 9 - Counter GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      initialBinding: BindingsBuilder(() {
        Get.put<CounterController>(CounterController());
      }),
      home: const CounterHomePage(),
    );
  }
}

/// Halaman utama dengan navigasi antara versi Obx dan versi GetBuilder,
/// sepenuhnya menggunakan StatelessWidget + GetX tanpa setState() sama sekali.
class CounterHomePage extends GetView<CounterController> {
  const CounterHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.colorScheme.inversePrimary,
        title: Obx(
          () => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Aplikasi Counter GetX',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              Text(
                controller.currentTabIndex.value == 0
                    ? 'Praktikum 9 · Versi 1: Obx (Reactive)'
                    : 'Praktikum 9 · Versi 2: GetBuilder (Manual)',
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
      ),
      body: Obx(
        () => controller.currentTabIndex.value == 0
            ? const CounterObxPage()
            : const CounterGetBuilderPage(),
      ),
      bottomNavigationBar: Obx(
        () => NavigationBar(
          selectedIndex: controller.currentTabIndex.value,
          onDestinationSelected: controller.changeTab,
          destinations: const [
            NavigationDestination(
              key: Key('nav_obx'),
              icon: Icon(Icons.bolt_outlined),
              selectedIcon: Icon(Icons.bolt),
              label: 'Versi Obx',
            ),
            NavigationDestination(
              key: Key('nav_getbuilder'),
              icon: Icon(Icons.tune_outlined),
              selectedIcon: Icon(Icons.tune),
              label: 'Versi GetBuilder',
            ),
          ],
        ),
      ),
    );
  }
}
