import 'package:flutter/material.dart';

class Second_screen extends StatelessWidget {
  final String name;
  const Second_screen({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second screen"),
        centerTitle: true,
        backgroundColor: Colors.amber,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(" Hello  $name   click Below Button  to come back to first page"),
          Row(
            children: [
              SizedBox(width: 100),
              SizedBox(
                width: 200,
                child: ElevatedButton(
                 
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("  <-  Move "),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
