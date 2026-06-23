import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:stopwatch/bindings/stop_watch_bindings.dart';
import 'package:stopwatch/screens/home_screen.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      initialBinding: stopWatchBindings(),
      home: HomeScreen(),
    );
  }
}
