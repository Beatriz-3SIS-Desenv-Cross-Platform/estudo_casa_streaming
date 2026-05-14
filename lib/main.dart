import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:filmesstreaming/ui/screens/filmes_screen.dart';

class MouseScrollBehavior extends MaterialScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
    PointerDeviceKind.touch,
    PointerDeviceKind.mouse,
    PointerDeviceKind.trackpad,
  };
}

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Filmes & Streaming',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      scrollBehavior: MouseScrollBehavior(),
      home: const FilmesScreen(),
    );
  }
}