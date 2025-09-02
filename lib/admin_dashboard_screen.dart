import 'package:flutter/material.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('لوحة تحكم المدير'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.ad_units), text: 'الإعلانات'),
              Tab(icon: Icon(Icons.people), text: 'المستخدمين'),
              Tab(icon: Icon(Icons.bar_chart), text: 'الإحصائيات'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            // Ads Management Tab
            Center(child: Text('إدارة الإعلانات (إضافة/تعديل/حذف)')),

            // Users Management Tab
            Center(child: Text('إدارة المستخدمين والتقارير')),

            // Statistics Tab
            Center(child: Text('عرض الإحصائيات (مستخدمين، بلاغات، ...)')),
          ],
        ),
      ),
    );
  }
}
