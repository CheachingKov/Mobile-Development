import 'package:flutter/material.dart';

void main() => runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: Colors.lightGreen[400],
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                ScoreCard(title: 'My score in Flutter', initialScore: 5),
                SizedBox(height: 24),
                ScoreCard(title: 'My score in Dart', initialScore: 3),
                SizedBox(height: 24),
                ScoreCard(title: 'My score in React', initialScore: 10),
              ],
            ),
          ),
        ),
      ),
    );

class ScoreCard extends StatefulWidget {
  final String title;
  final int initialScore;

  const ScoreCard({
    super.key,
    required this.title,
    this.initialScore = 1,
  });

  @override
  State<ScoreCard> createState() => _ScoreCardState();
}

class _ScoreCardState extends State<ScoreCard> {
  late int score;

  @override
  void initState() {
    super.initState();
    score = widget.initialScore;
  }

  void decrease() {
    setState(() {
      if (score > 1) {
        score--;
      }
    });
  }

  void increase() {
    setState(() {
      if (score < 10) {
        score++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            style: TextStyle(fontSize: 24, color: Colors.grey[600]),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(onPressed: decrease, icon: const Icon(Icons.remove)),
              IconButton(onPressed: increase, icon: const Icon(Icons.add)),
            ],
          ),
          const SizedBox(height: 8),
          ScoreBar(score: score),
        ],
      ),
    );
  }
}

class ScoreBar extends StatelessWidget {
  final int score;

  const ScoreBar({super.key, required this.score});

  Color get fillColor {
    return Color.lerp(Colors.green[300], Colors.green[900], score / 10)!;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 35,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: score / 10,
          child: Container(
            height: 35,
            decoration: BoxDecoration(
              color: fillColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}