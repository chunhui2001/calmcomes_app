import 'package:calmcomes_app/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:logger/logger.dart';

import 'package:timezone/data/latest_all.dart' as tzdata;

import 'application/app.dart';

void main() async {

  // 初始化时区数据
  tzdata.initializeTimeZones();

  // 确保组件初始化完毕
  WidgetsFlutterBinding.ensureInitialized();

  // 获取本地时区
  final local = (await FlutterTimezone.getLocalTimezone()).identifier;

  // 依赖注入
  await initializeDependencies();

  final log = sl<Logger>();

  // 应用程序启动成功后的操作
  WidgetsBinding.instance.addPostFrameCallback((_) {
    log.i(
      'App has started successfully: releaseMode=${bool.fromEnvironment('dart.vm.product')}, timezone=$local',
    );
  });

  // 捕获所有未处理的错误
  FlutterError.onError = (FlutterErrorDetails details) {
    log.e("捕获所有未处理的错误: ${details.stack}");
    FlutterError.dumpErrorToConsole(details);
  };

  runApp(App());
}
