import 'package:flutter/material.dart';

import '../core/app_data.dart';
import '../core/app_strings.dart';

class PortfolioController extends ChangeNotifier {
  final ScrollController scrollController = ScrollController();
  final Map<String, GlobalKey> sectionKeys = {
    for (final item in AppData.navigationItems) item.sectionKey: GlobalKey(),
  };

  String selectedSectionKey = AppStrings.sectionHome;

  PortfolioController() {
    scrollController.addListener(updateSelectedSectionFromScroll);
  }

  Future<void> scrollToSection(String sectionKey) async {
    final context = sectionKeys[sectionKey]?.currentContext;
    if (context == null) return;

    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 760),
      curve: Curves.easeInOutCubic,
      alignment: sectionKey == AppStrings.sectionHome ? 0 : 0.05,
    );
  }

  void updateSelectedSectionFromScroll() {
    var closestKey = selectedSectionKey;
    var closestDistance = double.infinity;

    sectionKeys.forEach((sectionKey, key) {
      final context = key.currentContext;
      if (context == null) return;

      final renderObject = context.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.attached) return;

      final verticalPosition = renderObject.localToGlobal(Offset.zero).dy;
      final distance = (verticalPosition - 130).abs();

      if (distance < closestDistance) {
        closestDistance = distance;
        closestKey = sectionKey;
      }
    });

    if (closestKey != selectedSectionKey) {
      selectedSectionKey = closestKey;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(updateSelectedSectionFromScroll);
    scrollController.dispose();
    super.dispose();
  }
}
