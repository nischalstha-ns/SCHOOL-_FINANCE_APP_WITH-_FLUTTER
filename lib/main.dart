import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:universal_platform/universal_platform.dart';
import 'screens/home_screen.dart';
import 'providers/finance_provider.dart';
import 'models/student.dart';

void main() {
  runApp(const SchoolFinanceApp());
}

class SchoolFinanceApp extends StatelessWidget {
  const SchoolFinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: _getDesignSize(),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => FinanceProvider()),
          ],
          child: MaterialApp(
            title: 'School Finance App',
            debugShowCheckedModeBanner: false,
            theme: ThemeData(
              primarySwatch: Colors.blue,
              useMaterial3: true,
              visualDensity: _getVisualDensity(),
            ),
            home: const HomeScreen(),
          ),
        );
      },
    );
  }

  Size _getDesignSize() {
    if (UniversalPlatform.isDesktop) {
      return const Size(1920, 1080);
    } else if (UniversalPlatform.isWeb) {
      return const Size(1440, 900);
    }
    return const Size(375, 812); // Mobile
  }

  VisualDensity _getVisualDensity() {
    if (UniversalPlatform.isDesktop) {
      return VisualDensity.compact;
    }
    return VisualDensity.adaptivePlatformDensity;
  }
}