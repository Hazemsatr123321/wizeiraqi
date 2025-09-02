import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'profile_screen.dart';
import 'about_screen.dart';

void main() {
  runApp(const KhartatiApp());
}

class KhartatiApp extends StatelessWidget {
  const KhartatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'خارطتي',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
        fontFamily: 'NotoKufiArabic',
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        fontFamily: 'NotoKufiArabic',
      ),
      themeMode: ThemeMode.system, // Support system theme switching
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  static const _initialCameraPosition = CameraPosition(
    target: LatLng(33.3128, 44.3614), // Coordinates for Baghdad
    zoom: 12,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('خارطتي'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'profile') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ProfileScreen()),
                );
              } else if (value == 'about') {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutScreen()),
                );
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              const PopupMenuItem<String>(
                value: 'profile',
                child: Text('الملف الشخصي'),
              ),
              const PopupMenuItem<String>(
                value: 'about',
                child: Text('عن التطبيق'),
              ),
            ],
          ),
        ],
      ),
      body: Stack(
        children: [
          // Google Map
          const GoogleMap(
            initialCameraPosition: _initialCameraPosition,
          ),

          // Ad Banner Placeholder at the top
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              height: 50,
              color: Colors.black.withOpacity(0.7),
              child: const Center(
                child: Text(
                  'Ad Banner (Admin Controlled)',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),

          // Reporting Buttons at the bottom
          Positioned(
            bottom: 20,
            left: 0,
            right: 0,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  const SizedBox(width: 16),
                  _buildReportButton(context, Icons.local_hospital, 'حادث', Colors.red),
                  _buildReportButton(context, Icons.pan_tool_alt, 'سيطرة', Colors.orange),
                  _buildReportButton(context, Icons.traffic, 'ازدحام', Colors.amber),
                  _buildReportButton(context, Icons.warning, 'مطب', Colors.yellow.shade700),
                  _buildReportButton(context, Icons.check_circle, 'طريق سالك', Colors.green),
                  const SizedBox(width: 16),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Implement search functionality
        },
        tooltip: 'بحث',
        child: const Icon(Icons.search),
      ),
    );
  }

  Widget _buildReportButton(BuildContext context, IconData icon, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            heroTag: label, // Unique heroTag for each FAB
            onPressed: () {
              // TODO: Implement report functionality
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('تم الإبلاغ عن: $label')),
              );
            },
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              color: Theme.of(context).brightness == Brightness.dark ? Colors.white : Colors.black,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
