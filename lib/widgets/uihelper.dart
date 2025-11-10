import 'package:flutter/material.dart';

class customtextfield extends StatelessWidget {
  final String hintText;
  final String lableText;
  final Function(String)? onChanged;
  final TextInputType keyboardType;

  customtextfield({
    required this.hintText,
    required this.lableText,
    this.onChanged,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(lableText),
        SizedBox(height: 10),
        TextField(
          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(color: Colors.black),
            ),
          ),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
