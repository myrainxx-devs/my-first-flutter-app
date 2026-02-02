import 'package:flutter/material.dart';

class MyAboutScreen extends StatelessWidget {
  const MyAboutScreen({super.key});

  
  static const double _spacing = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold( //layout container
      appBar: AppBar(
          backgroundColor: Theme.of(context).colorScheme.primary,
          title: const Text(
            'About Us',
          style: TextStyle(color: Colors.white,
          fontWeight: FontWeight.bold,
          ),
          ),
        ),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
      const SizedBox(height: _spacing),
      const Text(
            'About Our Graphic Design Library',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 0, 23, 63),
          ),
      ),
      const SizedBox(height: 12),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: Text(
          'Our collection focuses on clean layouts, thoughtful typography, and flexible components to help you build beautiful designs faster.',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 16,
            height: 1.4,
            color: Color.fromARGB(255, 0, 23, 63),
          ),
        ),
      ),
      const SizedBox(height: _spacing),
      ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, 'route3'
          );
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
            child: const Text('Go Back to Dashboard')
            )
            ]
          )
      )
    );
  }
}


