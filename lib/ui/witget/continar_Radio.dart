import 'package:flutter/material.dart';

class ContinarRadio extends StatelessWidget {
  Color colorContinar;
  String text;
  TextStyle textStyle;

  ContinarRadio({
    super.key,
    required this.colorContinar,
    required this.text,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(10),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: colorContinar,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(text, style: textStyle, textAlign: TextAlign.center),
      ),
    );
  }
}
