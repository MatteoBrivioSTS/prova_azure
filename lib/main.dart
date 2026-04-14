import 'package:flutter/material.dart';
import 'package:responsive_grid_list/responsive_grid_list.dart';
import 'package:flutter_new_layout/pages/MyHomePage.dart';
import 'package:flutter_new_layout/layout/SideBar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: 
      Scaffold(
        drawer: 
        Sidebar(title: 'Side Bar'),
        appBar: 
        AppBar(
          iconTheme: IconThemeData(color: const Color.fromARGB(255, 255, 255, 255)),
          centerTitle: true,
          title: 
          Text('Pandora Security Manager',style: TextStyle(color: Color.fromARGB(255, 255, 255, 255)),),
          backgroundColor: Color.fromARGB(255, 38, 0, 255),
          
        ),
        
        body:MyHomePage(title: 'homepage')
      ),
      
    );
  }
}




// Scaffold(),
//       debugShowCheckedModeBanner: false,
//       title: 'Flutter Demoooooooooo',
//       theme: ThemeData(
//         colorScheme: .fromSeed(
//           seedColor: const Color.fromARGB(255, 155, 0, 0),
//           brightness: Brightness.dark,
//         ),
//       ),
//       home: const MyHomePage(title: 'Flutter Demo Home Page'),