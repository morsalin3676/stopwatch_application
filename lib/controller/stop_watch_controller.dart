import 'dart:async';

import 'package:get/get.dart';

class stopWatchController extends GetxController{
  Timer? _timer;
  int _second = 0;
  bool _isRunning = false;

  int  get second =>_second;
  bool get  isRunning => _isRunning;

  void startTimer (){

    if(isRunning)return;
    _isRunning = true;

    _timer = Timer.periodic(
        Duration(seconds: 1),
            (timer){
          _second ++;
          update();
    }
    );
    update();

  }

  void stopTimer(){
    _timer!.cancel();
    _isRunning =false;
    update();
  }
  void resetTimer(){
    _timer!.cancel();
    _isRunning = false;
    _second = 0;
    update();
  }

  String get formettedTimer{
    final hours = (_second ~/ 3600).toString().padLeft(2,"0");
    final minutes = ((_second % 3600) ~/60).toString().padLeft(2,"0");
    final seconds = (_second % 60).toString().padLeft(2,"0");

    return "$hours : $minutes : $seconds";

  }
   @override
  void onClose() {
    _timer!.cancel();
    super.onClose();
  }
}