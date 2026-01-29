import 'package:flutter/material.dart';
import 'dashboard_screen.dart'; 

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.hometitle}); 

  final String hometitle;
  static const double _iconSize = 250;
  static const double _spacing = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(hometitle, 
        style: const TextStyle(color: Colors.white,
        fontWeight: FontWeight.bold,
        ),),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/my_logo.png',  width: _iconSize,
              height: _iconSize,),
            const SizedBox(height: 10),
            const Text(
              'My Graphic Design Library',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 23, 63),
                
              ),
            ),
            const SizedBox(height: _spacing),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const MyDashboard(),)); 
            }, 
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 4, 70, 124),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 70,
                vertical: 20,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Text('Click Here to Start!'))
          ]
        )
      )
    );
  }
}
