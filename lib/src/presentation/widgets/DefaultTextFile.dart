import 'package:flutter/material.dart';

class Defaulttextfile extends StatelessWidget {
  String label;
  IconData icon;
  Function(String text) onChanged;
  bool obscureText;

  Defaulttextfile({
    required this.label,
    required this.icon,
    required this.onChanged,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return TextField(
      obscureText: obscureText,
      onChanged: (text) {
        onChanged(text);
      },
      decoration: InputDecoration(
        label: Text(label, style: TextStyle(color: Colors.purple.shade50)),
        prefixIcon: Icon(icon, color: Colors.white),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.indigo.shade200),
        ),
      ),
      style: TextStyle(color: Colors.white),
    );
  }
}
