
import 'package:flutter/material.dart';
import 'package:my_first_flutter_application/pages/about_screen.dart';
import 'package:my_first_flutter_application/pages/dashboard_screen.dart';
import 'package:my_first_flutter_application/pages/registration_screen.dart';
import 'pages/home_screen.dart';

void main() {
  runApp(const MyLibraryApp()); 
}

class MyLibraryApp extends StatelessWidget {
  const MyLibraryApp({super.key}); 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Library Application',

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 0, 23, 63),
        ),
      ),
//setup routes inside the method
      routes: {
        'route1' :(context) => MySecondPage(),
        'route2' :(context) => MyAboutScreen(),
        'route3' :(context) => MyDashboard()
      },

      home: const MyHomePage(hometitle:  'Home | Library Application',), 
    ); 
  }
}




