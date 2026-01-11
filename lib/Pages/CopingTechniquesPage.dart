
import 'package:breatheasy/Pages/HydrationTracker.dart';
import 'package:breatheasy/Pages/MeditationApp.dart';

import 'MeditationPage.dart';
import 'package:flutter/material.dart';

class CopingTechniquesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F0E6),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 30.0, left: 10.0),
            child: Align(
              alignment: Alignment.topLeft,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black, size: 30.0),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  crossAxisSpacing: 20.0,
                  mainAxisSpacing: 20.0,
                  children: [
                   
                    _buildContainer(
                      context,
                      Icons.local_drink,
                      'Water',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => HydrationTracker(),
                          ),
                        );
                      },
                    ),
                  
                    _buildContainer(
                      context,
                      Icons.directions_run,
                      'Exercises',
                      () {
                        print("Exercise tapped"); 
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PhysicalExercisesPage(),
                          ),
                        );
                      },
                    ),
                   
                    _buildContainer(
                      context,
                      Icons.self_improvement,
                      'Meditation',
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MeditationPage(),
                          ),
                        );
                      },
                    ),
                   
                    _buildContainer(
                      context,
                      Icons.trending_up,
                      'Progress',
                      () {
                       
                      },
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildContainer(
      BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return Container(
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Color(0xFFB2AC88),
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color.fromARGB(255, 0, 10, 17), size: 40.0),
            SizedBox(height: 20.0),
            Text(
              title,
              style: TextStyle(fontSize: 20, color: Colors.black),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}