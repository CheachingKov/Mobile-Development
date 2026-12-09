import 'package:flutter/material.dart';
void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("Custome Button"),
        ),
        body: Padding(
          padding: EdgeInsets.all(10),
          child: Column(
            children: [
              CustomButton(label: ,),
              CustomButton(),
              CustomButton(),
            ],
          ),
        ),
      ),
    ),
  );

}

enum Buttontype {primary, secondary, disable}
enum Position {left, right}

class CustomButton extends StatelessWidget{
  final String label;
  final IconData icon;
  final Position iconPosition;
  final Buttontype buttonType;

  const CustomButton({super.key, required this.label, required this.icon, this.iconPosition = Position.left, this.buttonType = Buttontype.primary});

  @override
  Widget build(BuildContext context) {
    Color bgcolor = Colors.blue;
    if(buttonType == Buttontype.secondary){
      bgcolor = Colors.green;
    } if(buttonType == Buttontype.disable) {
      bgcolor = Colors.grey;
    }

    List<Widget> component = [
      Icon(icon, color: Colors.white),
      SizedBox(width: 10),
      Text(label, style: TextStyle(color: Colors.white, fontSize: 18),)
    ];

    if(iconPosition == Position.right){
      component = [
        Text(label, style: TextStyle(color: Colors.white, fontSize: 18),),
        SizedBox(width: 10),
        Icon(icon, color: Colors.white),
      ];
    }
  }

  return Container(
    decoration:
  )

}
