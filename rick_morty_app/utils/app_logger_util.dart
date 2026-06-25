import 'package:logger/logger.dart';

class AppLogger {
  static Logger log = Logger(
    printer: PrettyPrinter(
      methodCount: 0,
      errorMethodCount: 5,
      lineLength: 200,
      printEmojis: false,
    ),
  );
}
