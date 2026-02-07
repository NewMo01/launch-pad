import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:launch_pad/res.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final player = AudioPlayer();
  int colorInd = 0;

  List<Color> DEFAULT_COLOR = [];
  List<Color> TAPED_COLOR = [Colors.white, Colors.white];
  late List<Color> CURRENT_COLOR = DEFAULT_COLOR;

  bool isTaped = false;
  int tapedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'launch_pad',
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: _buildAppBar(),
        body: SafeArea(
          child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, childAspectRatio: 1 / 1.07),
              itemCount: 28,
              itemBuilder: (_, index) {
                if (isTaped && index == tapedIndex) {
                  CURRENT_COLOR = TAPED_COLOR;
                } else {
                  DEFAULT_COLOR = [COLORS[colorInd][0], COLORS[colorInd][1]];

                  CURRENT_COLOR = DEFAULT_COLOR;
                }
                colorInd = (colorInd + 1) % COLORS.length;

                return GestureDetector(
                  onTap: () async {
                    await _onTaping(index);
                  },
                  child: _buildGridItemView(),
                );
              }),
        ),
      ),
    );
  }

  Widget _buildGridItemView() => Container(
        decoration: BoxDecoration(
          border: BoxBorder.all(color: Colors.black, width: 3.0),
          borderRadius: BorderRadius.circular(10),
          gradient: RadialGradient(
            colors: CURRENT_COLOR,
            radius: 0.4,
          ),
        ),
      );

  PreferredSizeWidget _buildAppBar() => AppBar(
        title: Text(
          'Launch Pad',
          style: GoogleFonts.poppins(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.black,
      );

  Future _onTaping(int i) async {
    setState(() {
      tapedIndex = i;
      isTaped = true;
      player.play(AssetSource(SOUNDS[i]));
    });
    await Future.delayed(const Duration(milliseconds: 500));
    setState(() {
      isTaped = false;
      tapedIndex = -1;
    });
  }
}
