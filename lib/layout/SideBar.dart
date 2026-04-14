import 'package:flutter/material.dart';
import 'package:flutter_new_layout/const/AppColor.dart';
import 'package:flutter_new_layout/const/MediaQuerySize.dart';

class Sidebar extends StatelessWidget{
  final String title;

  const Sidebar({
    super.key,
    required this.title,
  });

@override
  Widget build(BuildContext context) {
    return Drawer(
      
      width: MediaQuerySize.wp(context, 80),
      elevation: 10,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            
            decoration: const BoxDecoration(
              color: Color.fromARGB(255, 255, 0, 0)
            ),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Text(
                title,
                style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontSize: 22),
              ),
            ),
          ),
          Container(
               color: Colors.black.withAlpha(76), // <— trasparenza regolabile

          )
        ],
      ),
    );
  }
}