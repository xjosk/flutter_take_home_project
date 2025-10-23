
import 'package:logger/logger.dart';

final _logger = Logger(printer: PrettyPrinter(), output: ApplicationConsoleOutput());

Logger get appLogger => _logger;

class ApplicationConsoleOutput extends LogOutput {
  @override
  void output(OutputEvent event) {
    print('*** Application Logger ***');

    event.lines.forEach(print);
  }
  
}