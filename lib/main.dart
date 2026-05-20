import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() => runApp(XylophoneApp());

class XylophoneApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Widget buttons(Color color, int no) {
      return Expanded(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: () {
            final player = AudioPlayer();
            player.play(AssetSource('note$no.wav'));
          },
          child: null,
        ),
      );
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: Text('XyloPhone'),
          backgroundColor: Colors.teal,
          centerTitle: true,
        ),
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              buttons(Colors.grey, 1),
              buttons(Colors.green, 2),
              buttons(Colors.red, 3),
              buttons(Colors.teal, 4),
              buttons(Colors.blue, 5),
              buttons(Colors.yellow, 6),
              buttons(Colors.orange, 7),
            ],
          ),
        ),
      ),
    );
  }
}
