import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "My Hobbies",
            style: TextStyle(color: Colors.black),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                height: 70,
                margin: EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color:Colors.green,
                  borderRadius: BorderRadius.circular(20),
                  
                ),
                child: Center(
                  child: Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left:30, right:20),
                        child: Icon(
                          Icons.travel_explore,
                          color: Colors.white,
                        ),
                      ),

                      Text(
                        "Trvelling",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      )
                    ],

                  ),

                ),
              ),
            ],
          ),
        ),
      ),

    ),
    
  );
}


