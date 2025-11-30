import 'package:calmcomes_app/logger/logging.dart';
import 'package:calmcomes_app/services/feeds_service.dart';
import 'package:get_it/get_it.dart';
import 'package:logger/logger.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  sl.registerSingleton<Logger>(logger());

  // services
  sl.registerSingleton<FeedService>(FeedService());
}