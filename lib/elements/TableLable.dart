import 'package:flutter/material.dart';
class TableLabel extends StatelessWidget {
  final String text;
  const TableLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      padding: const EdgeInsets.all(8),
      color: Colors.blueGrey,
      child: Text(
        text,
        
        softWrap: false,
        overflow: TextOverflow.ellipsis,

        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          
        ),
      ),
    );
  }
}

class TableCell extends StatelessWidget {
  final String text;
  const TableCell(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.all(8),
      child: Text(text),
    );
  }
}