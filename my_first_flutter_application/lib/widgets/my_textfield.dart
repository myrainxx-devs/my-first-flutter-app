import 'package:flutter/material.dart';

//Reusable Textfields

class MyTextfield extends StatelessWidget {
  //declare class variables that change in a textfield
  final String label;
  final IconData icon;
  final TextEditingController
  controller; //retrieve value of a textfield using controller

  //call the class variables that serves as parameter
  const MyTextfield({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller, //Dynamic
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        labelText: label, //Dynamic
        prefixIcon: Icon(icon), //Dynamic
        prefixIconColor: Color.fromARGB(255, 90, 90, 90),
      ),
    );
  }
}
