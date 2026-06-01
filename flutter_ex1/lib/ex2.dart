import 'package:flutter/material.dart';

enum ButtonType { primary, secondary, disabled }

enum IconPosition { left, right }

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.lable,
    required this.icon,
    this.type=ButtonType.primary,
    this.position=IconPosition.left,
  });
  final String lable;
  final IconData icon;
  final ButtonType type;
  final IconPosition position;

  Color getcolor() {
    if (type == ButtonType.primary) {
      return Colors.blue;
    } else if (type == ButtonType.secondary) {
      return Colors.green;
    } else {
      return Colors.grey;
    }
  }
  
  List<Widget> getPositionIcon() {
    if (position == IconPosition.left) {
      return [
        Icon(icon),
        Text(lable, style: TextStyle(color: Colors.black, fontSize: 20)),
      ];
    } else {
      return [
        Text(lable, style: TextStyle(color: Colors.black, fontSize: 20)),
        Icon(icon),
      ];
    }
  }
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      margin: EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: getcolor(),
      ),

      child: Row(
        mainAxisAlignment:MainAxisAlignment.center,
        children: getPositionIcon(),

      ),

    );
  }
}

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Custom buttons", 
            style: TextStyle(color: Colors.black, fontSize: 20,),
          ), 
        ),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              CustomButton(lable: "Submit", icon: Icons.check),
              CustomButton(lable: "Time", icon: Icons.access_time, type: ButtonType.secondary, position: IconPosition.right,),
              CustomButton(lable: "Account", icon: Icons.account_tree, type: ButtonType.disabled, position: IconPosition.right,),

            ],
          ),


        ),
      ),
    ),
  );
}

