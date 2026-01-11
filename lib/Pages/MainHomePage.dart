
import 'package:breatheasy/Pages/CopingTechniquesPage.dart';
import 'package:breatheasy/Pages/EmergencyHelpPage.dart';
import 'package:breatheasy/Pages/GratitudeFormPage.dart';
import 'package:breatheasy/Pages/PanicButtonPage.dart';
import 'package:breatheasy/Pages/ProfileForm.dart';
import 'package:breatheasy/Pages/SettingPageApp.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import '';

class MainHomePage extends StatefulWidget {
  @override
  _MainHomePageState createState() => _MainHomePageState();
}

class _MainHomePageState extends State<MainHomePage> {
  int _selectedIndex = 1;
  bool isDarkMode = false;

  void onDarkModeChanged(bool value) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _pages = [
      ProfileForm(),
      HomePage(),
      SettingsPage(isDarkMode: isDarkMode, onDarkModeChanged: onDarkModeChanged),
    ];

    return Scaffold(
      backgroundColor: isDarkMode ? Colors.grey[900] : Color(0xFFFFF0F0),
      body: _pages[_selectedIndex],
      bottomNavigationBar: CurvedNavigationBar(
        index: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        animationDuration: Duration(milliseconds: 300),
        backgroundColor: isDarkMode ? Colors.black : Color(0xFFFFFFF0),
        color: Color.fromARGB(255, 222, 166, 220),
        buttonBackgroundColor: Color(0xFFA4B8D4),
        items: [
          Icon(Icons.person, color: Colors.white),
          Icon(Icons.home, color: Colors.white),
          Icon(Icons.settings, color: Colors.white),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFFFFF0), Colors.white],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            expandedHeight: 200,
            automaticallyImplyLeading: false,
            backgroundColor: Color.fromARGB(255, 210, 186, 248),
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(fit: StackFit.expand, children: [
                Center(
                  child: Text(
                    "BreatheEasy",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
              ]),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PanicButtonPage()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      color: Color(0xFFFF6F61),
                      child: Container(
                        height: 200,
                        width: MediaQuery.of(context).size.width * 0.9,
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.warning, color: Colors.white, size: 50),
                            SizedBox(height: 20),
                            Text(
                              "Panic",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => GratitudeFormPage()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      color: Color(0xFF8AB8E8),
                      child: Container(
                        height: 200,
                        width: MediaQuery.of(context).size.width * 0.9,
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.favorite, color: Colors.white, size: 50),
                            SizedBox(height: 20),
                            Text(
                              "Gratitude",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => CopingTechniquesPage()),
                      );
                    },
                    child: Card(
                      elevation: 10,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      color: Color(0xFFEA9BAA),
                      child: Container(
                        height: 200,
                        width: MediaQuery.of(context).size.width * 0.9,
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.self_improvement,
                                color: Colors.white, size: 50),
                            SizedBox(height: 20),
                            Text(
                              "Coping",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFD7B38C),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    height: 200,
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.auto_awesome, color: Colors.white, size: 50),
                        SizedBox(height: 20),
                        Text(
                          "Placeholder",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  
                    SizedBox(height: 20),
                     GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => EmergencyHelpPage()),
                      );
                    },
                 child:  Container(
                    decoration: BoxDecoration(
                      color: Color(0xFFA8C3A0),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    height: 200,
                    width: MediaQuery.of(context).size.width * 0.9,
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.warning_amber, color: Colors.white, size: 50),
                        SizedBox(height: 20),
                        Text(
                          "Emergency",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                     )     
                ],
          
                        ),
            ),
          ),
        ],
      ),
    );
  }
}