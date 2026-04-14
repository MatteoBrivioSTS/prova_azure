// import 'package:flutter/material.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:flutter_new_layout/const/MediaQuerySize.dart';

// class HomePageButton extends StatelessWidget {
//   final String icon;
//   final String text;
//   final VoidCallback? onPressed;

//   const HomePageButton({
//     super.key,
//     required this.icon,
//     required this.text,
//     this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton(
//       onPressed: onPressed ?? () {},
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(50),
//         ),
//         padding: EdgeInsets.all(MediaQuerySize.wp(context,5)),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           SvgPicture.asset(icon, height: MediaQuerySize.wp(context,15), width: MediaQuerySize.wp(context,15)),
//           SizedBox(width: MediaQuerySize.wp(context,5)),
//           Expanded(
//             child: Text(
//               text,
//               maxLines: 1,
//               overflow: TextOverflow.ellipsis,
//               style: TextStyle(
//                 fontWeight: FontWeight.w900,
//                 fontSize: MediaQuerySize.wp(context,5),
//                 color: Color.fromARGB(255, 0, 0, 0)
//               ),
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_new_layout/pages/MyHomePage.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_new_layout/const/MediaQuerySize.dart';

class HomePageButton extends StatelessWidget {
  final String icon;
  final String text;
  final VoidCallback? onPressed;
  final int columns;

  const HomePageButton({
    super.key,
    required this.icon,
    required this.text,
    required this.columns,
    this.onPressed,
  });

  

  @override
  Widget build(BuildContext context) {
    final cfg = MediaQuerySize.getParamColumn(columns, context);
    return ElevatedButton(
      onPressed: onPressed ?? () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(40),
        ),
        // padding: EdgeInsets.symmetric(
        //   horizontal: 15,
        //   vertical: 15,
        // ),
      ),
      child: Row(
        children: [

          Flexible(
            flex: 0,
            child: SvgPicture.asset(
              icon,
              width: MediaQuerySize.wp(context, cfg.iconSize),
              height: MediaQuerySize.wp(context, cfg.iconSize),
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(width: MediaQuerySize.wp(context, 4)),

          /// TESTO - non sborda mai ed è sempre visibile
          Expanded(
            child: Text(
              text,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: MediaQuerySize.wp(context, cfg.fontSize),
                color: Colors.black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}