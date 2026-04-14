import 'package:flutter/material.dart';
import 'package:flutter_new_layout/elements/HomePageButton.dart';
import 'package:flutter_new_layout/elements/HomePageButtonLogo.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_new_layout/const/MediaQuerySize.dart';
// import 'package:flutter_new_layout/pages/ControlloAccessi.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 7, 0, 71),
      body: LayoutBuilder(
        builder: (context, constraints) {
          
          double width = constraints.maxWidth;
          int columns = 1;

          if (width > 1024) {
            columns = 3;           // desktop
          } else if (width > 600) {
            columns = 2;           // tablet
          }
          final cfg = MediaQuerySize.getParamColumn(columns, context);

          return Container(
            

            child: Column(
              children: [
                
              // Container(
              //   width: double.infinity,
              //   color: Colors.white,
              //   child: HomePageButtonLogo(image: 'assets/icons/PSMlogo.png',text:'Pandora Security Manager'),
              // ),
                    
              Expanded(child: GridView.count(
                            padding: EdgeInsets.all(MediaQuerySize.wp(context, MediaQuerySize.wp(context, cfg.gridViewPadding))),
            crossAxisCount: columns,
            crossAxisSpacing: MediaQuerySize.wp(context, cfg.crossAxSpace),
            mainAxisSpacing: MediaQuerySize.wp(context, cfg.mainAxSpace),
            childAspectRatio: MediaQuerySize.getParamColumn(columns, context).childRatio, // responsive!
            children: [
              // HomePageButton(
              //   icon: 'assets/icons/badge-svgrepo-com.svg',
              //   text: 'Controllo accessi',
              //   columns: columns,
              //   onPressed: (){
              //     Navigator.push(
              //       context,
              //       MaterialPageRoute(builder: (context) => const TestScroll()),
              //     );

              //   },
              // ),
              HomePageButton(
                icon: 'assets/icons/camera-svgrepo-com.svg',
                text: 'TVCC',
                columns: columns,
              ),
              HomePageButton(
                icon: 'assets/icons/car-svgrepo-com.svg',
                text: 'Lettura targhe',
                columns: columns,
              ),
              HomePageButton(
                icon: 'assets/icons/fire-alarm-svgrepo-com.svg',
                text: 'Anti incendio',
                columns: columns,
              ),
              HomePageButton(
                icon: 'assets/icons/lock-keyhole.svg',
                text: 'Anti intrusione',
                columns: columns,
              ),
              HomePageButton(
                icon: 'assets/icons/gears-svgrepo-com.svg',
                text: 'Opzioni',
                columns: columns,
              ),
            ],
          ),)
              ],
            )
            
          );
        },
      ),
    );
  }
}