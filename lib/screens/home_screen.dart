import 'package:flutter/material.dart';
import 'package:stopwatch/controller/stop_watch_controller.dart';
import 'package:get/get.dart';
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final stopWatchController controller = Get.find<stopWatchController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Stopwatch"),
        centerTitle: true,
      ),
      body: Center(
        child: GetBuilder<stopWatchController>(builder: (controller){
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(controller.formettedTimer,  style: const TextStyle(
                fontSize: 45,
                fontWeight: FontWeight.bold,
              ),),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(onPressed: controller.startTimer, 
                      child: Text("Start Timer")),
                  const SizedBox(width: 15),
                  ElevatedButton(onPressed: controller.stopTimer,
                      child: Text("Stop Timer")),
                  const SizedBox(width: 15,),
                  ElevatedButton(onPressed: controller.resetTimer,
                      child: Text("Reset Timer")),
                ],
              )
            ],
          );
        }),
      ),
    );
  }
}
