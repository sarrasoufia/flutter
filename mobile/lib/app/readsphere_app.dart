
import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'main_navigation.dart';

class ReadSphereApp extends StatelessWidget {
  const ReadSphereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ReadSphere',
      theme: AppTheme.lightTheme,
      home: const MainNavigation(),
    );
  }
}
