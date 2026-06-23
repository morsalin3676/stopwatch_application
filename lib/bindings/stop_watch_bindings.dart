import 'package:get/get.dart';
import 'package:stopwatch/controller/stop_watch_controller.dart';

class stopWatchBindings extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<stopWatchController>(
          () => stopWatchController(),
    );
  }
}
