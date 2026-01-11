import 'package:flutter/material.dart';
import 'dart:async';

class PanicButtonPage extends StatefulWidget {
  @override
  _PanicButtonPageState createState() => _PanicButtonPageState();
}

class _PanicButtonPageState extends State<PanicButtonPage>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  String _instruction = "Breathe in for 4 seconds";
  int _currentTime = 4;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4),
    );

    _animation = Tween<double>(begin: 50, end: 150).animate(_controller)
      ..addListener(() {
        setState(() {});
      });

    _startMeditation();
  }

  void _startMeditation() {
    setState(() {
      _instruction = "Breathe in for 4 seconds";
      _currentTime = 4;
    });
    _controller.duration = Duration(seconds: 4);
    _controller.forward().whenComplete(() => _startHoldBreath());
  }

  void _startHoldBreath() {
    setState(() {
      _instruction = "Hold for 7 seconds";
      _currentTime = 7;
    });
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime--;
      });
      if (_currentTime == 0) {
        timer.cancel();
        _startBreathOut();
      }
    });
  }

  void _startBreathOut() {
    setState(() {
      _instruction = "Breathe out for 8 seconds";
      _currentTime = 8;
    });
    _controller.duration = Duration(seconds: 8);
    _controller.reverse().whenComplete(() => _startMeditation());
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        _currentTime--;
      });
      if (_currentTime == 0) {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) { 
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFCBA4), Color(0xFFF5F5F5)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Container(
                    width: _animation.value,
                    height: _animation.value,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.5),
                        border: Border.all(color: Colors.black, width: 2)),
                    child: Center(
                      child: Text(
                        '$_currentTime',
                        style: TextStyle(
                          fontSize: 30,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    _instruction,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              top: 40,
              left: 10,
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.black, size: 30),
                onPressed: () {
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}