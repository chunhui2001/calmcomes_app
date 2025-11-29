import 'package:calmcomes_app/screens/index_screen.dart';
import 'package:calmcomes_app/screens/index_screen2.dart';
import 'package:flutter/material.dart';
import 'package:calmcomes_app/routes/route_generator.dart';
import 'package:calmcomes_app/themes/app_theme.dart';

// 全局导航 key
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class App extends StatefulWidget {
  const App({super.key});


  @override
  State<StatefulWidget> createState() => _AppState();

}

class _AppState extends State<App> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Calmcomes App',
        theme: theme(),
        navigatorKey: navigatorKey, // 绑定 navigatorKey
        initialRoute: IndexScreen.routeName,
        onGenerateRoute: RouteGenerator.generate
    );
  }
}