import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:universal_platform/universal_platform.dart';
import 'package:provider/provider.dart';
import '../providers/finance_provider.dart';
import 'students_screen.dart';
import 'reports_screen.dart';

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
      body: _buildBody(context),
      drawer: UniversalPlatform.isMobile ? _buildDrawer(context) : null,
    );
  }

  Widget _buildBody(BuildContext context) {
    if (UniversalPlatform.isDesktop || UniversalPlatform.isWeb) {
      return Row(
        children: [
          SizedBox(width: 250.w, child: _buildSidebar(context)),
          Expanded(child: _buildMainContent()),
        ],
      );
    }
    return _buildMainContent();
  }

  Widget _buildSidebar(BuildContext context) {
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
            leading: const Icon(Icons.people),
            title: Text('Students', style: TextStyle(fontSize: 16.sp)),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StudentsScreen())),
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: Text('Payments', style: TextStyle(fontSize: 16.sp)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: Text('Reports', style: TextStyle(fontSize: 16.sp)),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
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
            leading: const Icon(Icons.people),
            title: const Text('Students'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const StudentsScreen())),
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet),
            title: const Text('Payments'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('Reports'),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ReportsScreen())),
          ),
        ],
      ),
    );
  }

  Widget _buildMainContent() {
    return Consumer<FinanceProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('School Finance Dashboard', style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold)),
              SizedBox(height: 20.h),
              Expanded(
                child: GridView.count(
                  crossAxisCount: _getCrossAxisCount(),
                  crossAxisSpacing: 16.w,
                  mainAxisSpacing: 16.h,
                  children: [
                    _buildCard('Total Students', '${provider.totalStudents}', Icons.people, Colors.blue),
                    _buildCard('Total Revenue', '\$${provider.totalRevenue.toStringAsFixed(0)}', Icons.trending_up, Colors.green),
                    _buildCard('Pending Amount', '\$${provider.totalPending.toStringAsFixed(0)}', Icons.pending_actions, Colors.orange),
                    _buildCard('Overdue Payments', '${provider.overdueCount}', Icons.warning, Colors.red),
                  ],
                ),
              ),
            ],
          ),
        );
      },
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