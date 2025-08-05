// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:todo_app/utilities/my_button.dart';

class DialogBox extends StatelessWidget {
  final contoller;
  VoidCallback onSave;
  VoidCallback onCancel;
   DialogBox({super.key, required this.contoller, required this.onSave, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.pink[100],
      content: SizedBox(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
          // get user input
          TextField(
            controller: contoller,
            decoration: InputDecoration(border: OutlineInputBorder(),
            hintText: "Add a new task",
            ),
          ),

          // buttons -> save and cancel
          Row(children: [
            // save button 
            MyButton(text: "Save", onPressed: onSave),

            const SizedBox(width: 100,),

            // cancel button
            MyButton(text: "Cancel", onPressed: onCancel)
          ],)
        ],),
      ),
    );
  }
}