import 'package:calmcomes_app/screens/index_screen2.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

import 'package:calmcomes_app/screens/index_screen.dart';

var logger = Logger();

class RouteGenerator {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
      case IndexScreen.routeName:
        return MaterialPageRoute(builder: (_) => IndexScreen());
      case Index2Screen.routeName:
        return MaterialPageRoute(builder: (_) => Index2Screen());
      default:
        return null;
    }
  }
}