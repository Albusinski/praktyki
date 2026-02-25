import 'package:flutter/material.dart';
import 'kalkulator_screen.dart';
// import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';

void main(){
  // debugPaintSizeEnabled = true;
  WidgetsFlutterBinding.ensureInitialized();
   SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
     runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kalkulator',
      theme: ThemeData.dark(),
      home: KalkulatorScreen(),
    );
  }
}