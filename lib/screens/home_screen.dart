import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:universal_platform/universal_platform.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('School Finance', style: TextStyle(fontSize: 20.sp)),
        backgroundColor: Colors.blue.shade600,
        foregroundColor: Colors.white,
      ),
      body: _buildBody(),
      drawer: UniversalPlatform.isMobile ? _buildDrawer() : null,
    );
  }

  Widget _buildBody() {
    if (UniversalPlatform.isDesktop || UniversalPlatform.isWeb) {
      return Row(
        children: [
          SizedBox(width: 250.w, child: _buildSidebar()),
          Expanded(child: _buildMainContent()),
        ],
      );
    }
    return _buildMainContent();
  }

  Widget _buildSidebar() {
    return Container(
      color: Colors.grey.shade100,
      child: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: Text('Dashboard', style: TextStyle(fontSize: 16.sp)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: Text('Expenses', style: TextStyle(fontSize: 16.sp)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.receipt),
            title: Text('Income', style: TextStyle(fontSize: 16.sp)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: Text('Reports', style: TextStyle(fontSize: 16.sp)),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue.shade600),
            child: Text('Menu', style: TextStyle(color: Colors.white, fontSize: 24.sp)),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Dashboard'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text('Expenses'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.receipt),
            title: const Text('Income'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('Reports'),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Welcome to School Finance App', style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold)),
          SizedBox(height: 20.h),
          Expanded(
            child: GridView.count(
              crossAxisCount: _getCrossAxisCount(),
              crossAxisSpacing: 16.w,
              mainAxisSpacing: 16.h,
              children: [
                _buildCard('Total Balance', '\$5,240', Icons.account_balance, Colors.green),
                _buildCard('Monthly Expenses', '\$1,850', Icons.trending_down, Colors.red),
                _buildCard('Monthly Income', '\$3,200', Icons.trending_up, Colors.blue),
                _buildCard('Pending Bills', '5', Icons.pending_actions, Colors.orange),
              ],
            ),
          ),
        ],
      ),
    );
  }

  int _getCrossAxisCount() {
    if (UniversalPlatform.isDesktop) return 4;
    if (UniversalPlatform.isWeb) return 3;
    return 2;
  }

  Widget _buildCard(String title, String value, IconData icon, Color color) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40.sp, color: color),
            SizedBox(height: 8.h),
            Text(title, style: TextStyle(fontSize: 14.sp), textAlign: TextAlign.center),
            SizedBox(height: 4.h),
            Text(value, style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: color)),
          ],
        ),
      ),
    );
  }
}