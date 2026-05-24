import 'package:flutter/material.dart';

class SelectType extends StatelessWidget {
  final String text;
  const SelectType({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: const Color.fromARGB(255, 64, 226, 251),
      ),

      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
      ),
    );
  }
}
