import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'app/portfolio_app.dart';
import 'state/portfolio_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    ChangeNotifierProvider(
      create: (context) => PortfolioController(),
      child: const PortfolioApp(),
    ),
  );
}
