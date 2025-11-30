import 'package:calmcomes_app/screens/index_screen.dart';
import 'package:calmcomes_app/screens/waiter_screen.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

import 'package:calmcomes_app/screens/index_screen_sliver.dart';

var logger = Logger();

class RouteGenerator {
  static Route<dynamic>? generate(RouteSettings settings) {
    switch (settings.name) {
      case IndexScreen.routeName:
        return MaterialPageRoute(builder: (_) => IndexScreen());
      case IndexScreenSliver.routeName:
        return MaterialPageRoute(builder: (_) => IndexScreen());
      case WaitersScreen.routeName:
        return MaterialPageRoute(builder: (_) => WaitersScreen());
      default:
        return null;
    }
  }
}