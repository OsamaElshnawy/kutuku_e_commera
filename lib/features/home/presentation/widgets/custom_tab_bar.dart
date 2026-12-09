import 'package:flutter/material.dart';

class CustomTabBar extends StatelessWidget {
  const CustomTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return const TabBar(
      indicatorColor: Color(0xFF5B419A), // لون الخط النشط
      indicatorWeight: 3,
      indicatorSize: TabBarIndicatorSize.label,
      dividerColor: Colors.transparent, // إخفاء الخط الفاصل الافتراضي
      labelColor: Colors.black,
      unselectedLabelColor: Colors.grey,
      labelStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      tabs: [
        Tab(text: 'Home'),
        Tab(text: 'Category'),
      ],
    );
  }
}
