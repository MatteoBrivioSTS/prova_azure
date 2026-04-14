import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_new_layout/const/MediaQuerySize.dart';

class HomePageButtonLogo extends StatelessWidget {
  final String image;
  final VoidCallback? onPressed;
  final String text;

  const HomePageButtonLogo({
    super.key,
    required this.image,
    this.onPressed,
    required this.text
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor:Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0),
        ),
        padding: EdgeInsets.all(MediaQuerySize.wp(context,1)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(image, height: MediaQuerySize.wp(context,15), width: MediaQuerySize.wp(context,100)),
            Text(
            text,
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.bold,
              fontSize: MediaQuerySize.wp(context,6),
            ),
          ),
            
          // SizedBox(height: MediaQuerySize.wp(context,5)),
          
        ],
      ),
    );
  }
}