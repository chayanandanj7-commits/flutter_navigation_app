import 'package:flutter/material.dart';
import 'package:practice_app/second_screen.dart';

class First_screen extends StatefulWidget {
  const First_screen({super.key});

  @override
  State<First_screen> createState() => _First_screenState();
}

class _First_screenState extends State<First_screen> {
  TextEditingController namecontrol = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("First screen"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: double.infinity,
            height: 60,
            child: TextField(
              controller: namecontrol,

              decoration: InputDecoration(
                hintText: "Enter your name ",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ),
          Text("Click below to move to second page "),
          Row(
            children: [
              SizedBox(width: 100),
              SizedBox(
                width: 200,
                child: FloatingActionButton(
                  backgroundColor: Colors.blue,
                  onPressed: () {
                    String name = namecontrol.text;
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Second_screen(name: name),
                      ),
                    );
                  },
                  child: Text("Move -> "),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
