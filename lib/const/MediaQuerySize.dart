import 'package:flutter/material.dart';

class MediaQuerySize {
  
  final double fontSize;
  final double iconSize;
  final double padding;
  final double mainAxSpace;
  final double crossAxSpace;
  final double childRatio;
  final double gridViewPadding;

  const MediaQuerySize({
    this.fontSize = 5,
    this.iconSize = 5,
    this.padding = 5,
    this.mainAxSpace = 5,
    this.crossAxSpace = 5,
    this.childRatio = 5,
    this.gridViewPadding = 5
  });
  
  static double wp(BuildContext context, double percent) {
    return MediaQuery.of(context).size.width * (percent / 100);
  }

  static MediaQuerySize getParamColumn(int columns, BuildContext context){
    switch(columns){
      // cellulare
      case 1:
        return MediaQuerySize(
          fontSize: MediaQuerySize.wp(context, 1.6), 
          iconSize: MediaQuerySize.wp(context, 3),
          padding: MediaQuerySize.wp(context, 0.1),
          mainAxSpace: MediaQuerySize.wp(context, 1.5),
          crossAxSpace: MediaQuerySize.wp(context, 2),
          childRatio: 3,
          gridViewPadding: 2.5);
      // ipad
      case 2:
        return MediaQuerySize(
          fontSize: MediaQuerySize.wp(context, 0.4), 
          iconSize: MediaQuerySize.wp(context, 1),
          padding: MediaQuerySize.wp(context, 0.1),
          mainAxSpace: MediaQuerySize.wp(context, 1),
          crossAxSpace: MediaQuerySize.wp(context, 1),
          childRatio: 2.5,
          gridViewPadding: 0.5);
      // desktop
      case 3:
        return MediaQuerySize(
          fontSize: MediaQuerySize.wp(context, 0.15), 
          iconSize: MediaQuerySize.wp(context, 0.4),
          padding: MediaQuerySize.wp(context, 3),
          mainAxSpace: MediaQuerySize.wp(context, 0.2),
          crossAxSpace: MediaQuerySize.wp(context, 0.2),
          childRatio: 2,
          gridViewPadding: 0.2);
          case 6:
        return MediaQuerySize(
          fontSize: MediaQuerySize.wp(context, 0.15), 
          iconSize: MediaQuerySize.wp(context, 0.4),
          padding: MediaQuerySize.wp(context, 3),
          mainAxSpace: MediaQuerySize.wp(context, 0.2),
          crossAxSpace: MediaQuerySize.wp(context, 0.2),
          childRatio: 1,
          gridViewPadding: 0.1);
      default:  
        return MediaQuerySize(
          fontSize: MediaQuerySize.wp(context, 5), 
          iconSize: MediaQuerySize.wp(context, 5),
          padding: MediaQuerySize.wp(context, 5),
          mainAxSpace: MediaQuerySize.wp(context, 2),
          crossAxSpace: MediaQuerySize.wp(context, 0.1),
          childRatio: MediaQuerySize.wp(context, 5),
          gridViewPadding: 7);
    }
  }

}