import 'package:logger/logger.dart';

import 'package:calmcomes_app/commons/iso_8601.dart';

Logger logger() {
  return Logger(
    filter: LoggerFilter(),
    printer: CustomerPrinter(),
  );
}

class LoggerFilter extends LogFilter {
  @override
  bool shouldLog(LogEvent event) {
    return true;
  }
}

class CustomerPrinter extends LogPrinter {

  final RegExp regExp = RegExp(r'\(([^)]+)\)');

  static final Map<Level, AnsiColor> DefaultLevelColors = {
    Level.trace: AnsiColor.fg(AnsiColor.grey(0.5)),
    Level.debug: const AnsiColor.fg(199),
    Level.info: const AnsiColor.fg(12),
    Level.warning: const AnsiColor.fg(208),
    Level.error: const AnsiColor.fg(196),
    Level.fatal: const AnsiColor.fg(199),
  };

  static List<Map<String, dynamic>> logList = [];

  CustomerPrinter();

  @override
  List<String> log(LogEvent event) {
    String line = getLoggerLine(event.stackTrace ?? StackTrace.current);

    final now = event.time.toUtc();
    final time = ISO8601.toDateString(now);
    final color = DefaultLevelColors[event.level];
    final message = event.message.toString();
    final level = event.level.name.toUpperCase();

    return [
      color!('$time $level [$line] - $message'),
    ];
  }

  String getLoggerLine(StackTrace? stackTrace) {
    List<String> lines = stackTrace
        .toString()
        .split('\n')
        .where(
          (line) => line.isNotEmpty,
    ).toList();

    Iterable<RegExpMatch> matches = regExp.allMatches(lines[3]);

    return matches.first.group(1)!;
  }
}