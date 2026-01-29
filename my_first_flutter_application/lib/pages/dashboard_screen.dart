import 'package:flutter/material.dart';
import 'home_screen.dart'; 

class MyDashboard extends StatelessWidget {
  const MyDashboard({super.key});

  static const double _iconSize = 400;
  static const double _spacing =  10;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: const Text(
          'Library Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        foregroundColor: Colors.white,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/dashboard_icon.png', width: _iconSize),
          const Center(
            child: Text(
              'Welcome to Graphic Art Library Dashboard!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, 'route1'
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
            child: const Text('Register')
            ),

          const SizedBox(height: _spacing),

          ElevatedButton(
        onPressed: () {
          Navigator.pushNamed(context, 'route2'
          );
        }, 
        style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 2, 99, 163),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: 70,
                vertical: 20,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
            ),
            child: const Text('About Us')
            ),

            const SizedBox(height: _spacing),
          
          ElevatedButton(
    onPressed: () {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const MyHomePage(hometitle: 'Home'),
        ),
        (route) => false,
      );
    },
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 80, 0, 0),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(
        horizontal: 70,
        vertical: 20,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
    ),
    child: const Text('Logout'),
  ),
        ],
      ),
    );
  }
}
