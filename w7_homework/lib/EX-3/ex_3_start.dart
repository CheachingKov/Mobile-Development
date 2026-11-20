import 'package:flutter/material.dart';

List<String> images = [
  "assets/w4-s2/bird.jpg",
  "assets/w4-s2/bird2.jpg",
  "assets/w4-s2/insect.jpg",
  "assets/w4-s2/girl.jpg",
  "assets/w4-s2/man.jpg",
];

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false, // Why this line ? Can you explain it ?
      home: ImageGalary(),
    ));


class ImageGalary extends StatefulWidget {
  const new({super.key});

  @override
  State<ImageGalary> createState() => _ImageGalaryState();
}

class _ImageGalaryState extends State<ImageGalary> {
  int currentIndex = 0;

  void goToPrevious(){
    setState(() {
      if(currentIndex == 0){
        currentIndex = images.length - 1;
      }else{
        currentIndex--;
      }
    });
  } 

  void goToNext(){
    setState(() {
      if(currentIndex == images.length - 1){
        currentIndex = 0;
      }else{
        currentIndex++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.green[50],
        appBar: AppBar(
          backgroundColor: Colors.green[400],
          title: const Text('Image viewer'),
          actions: <Widget>[
            IconButton(
              icon: const Icon(Icons.navigate_before),
              tooltip: 'Go to the previous image',
              onPressed: goToPrevious,
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 0, 50, 0),
              child: IconButton(
                icon: const Icon(Icons.navigate_next),
                tooltip: 'Go to the next image',
                onPressed: goToNext,
              ),
            ),
          ],
        ),
        body: Image.asset(images[currentIndex]),
      );
  }
}