import 'package:flutter/material.dart';

void main() => runApp(
  MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Custom buttons"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SelectableButton(),
              SizedBox(height: 16),
              SelectableButton(),
              SizedBox(height: 16),
              SelectableButton(),
              SizedBox(height: 16),
              SelectableButton(),
            ],
          ),
        ),
      ),
    ));

class SelectableButton extends StatefulWidget {
  const new({super.key});

  @override
  State<SelectableButton> createState() => SelectableButtonState();
}

class SelectableButtonState extends State<SelectableButton> {
  bool isSelected = false;

  String get buttonText{
    if(isSelected){
      return "Selected";
    }
    return "Not selected";
  }

  Color get textColor{
    if(isSelected){
      return Colors.white;
    }
    return Colors.black;
  }

  Color get bgColor{
    if(isSelected){
      return Colors.blue.shade500;
    }
    return Colors.blue.shade50;
  }

  
  void toggleSelected(){
    setState(() {
      isSelected = !isSelected;
    });
  }



  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 400,
      height: 100,
      child: ElevatedButton(
        onPressed: toggleSelected,
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: textColor,
        ),
        child: Text(buttonText),
      ),
    );
  }
}
