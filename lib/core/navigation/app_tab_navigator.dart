import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/routes/app_routes.dart';

abstract final class AppTabNavigator {
  static const Map<int, String> _routesByIndex = <int, String>{
    0: AppRoutes.dashboard,
    1: AppRoutes.home,
    2: AppRoutes.details,
  };

  static void navigate(BuildContext context, int targetIndex, int currentIndex) {
    if (targetIndex == currentIndex) {
      return;
    }

    final String? targetRoute = _routesByIndex[targetIndex];
    if (targetRoute == null) {
      return;
    }

    Navigator.of(context).pushNamed(targetRoute);
  }
}
