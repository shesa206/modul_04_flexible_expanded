import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Pemutar Musik',
      theme: ThemeData.dark(),
      home: const Scaffold(
        body: Center(
          child: Text('Pemutar Musik', style: TextStyle(fontSize: 20)),
        ),
        bottomNavigationBar: ControlBar(),
      ),
    );
  }
}

class ControlBar extends StatelessWidget {
  const ControlBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(child: _tombol(Icons.shuffle)),
            Expanded(child: _tombol(Icons.skip_previous)),
            Flexible(
              flex: 2,
              fit: FlexFit.tight,
              child: _tombol(Icons.play_circle_fill, ukuran: 72),
            ),
            Expanded(child: _tombol(Icons.skip_next)),
            Expanded(child: _tombol(Icons.repeat)),
          ],
        ),
      ),
    );
  }
}

IconButton _tombol(IconData ikon, {double ukuran = 28}) {
  return IconButton(
    onPressed: () {},
    iconSize: ukuran,
    color: Colors.white,
    icon: Icon(ikon),
  );
}
