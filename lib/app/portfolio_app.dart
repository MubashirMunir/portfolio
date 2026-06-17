import 'package:flutter/material.dart';

import '../core/app_strings.dart';
import '../pages/home_page.dart';
import 'portfolio_theme.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      theme: PortfolioTheme.darkTheme,
      home: const HomePage(),
    );
  }
}
