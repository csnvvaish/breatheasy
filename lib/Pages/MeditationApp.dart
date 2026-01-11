import 'dart:io';

import 'package:flutter/material.dart';
import 'dart:async';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:vibration/vibration.dart';


void main() {
  runApp(MeditationApp());
}


class MeditationApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Physical Exercises',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: PhysicalExercisesPage(),
    );
  }
}


class PhysicalExercisesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Physical Exercises'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose an exercise to start:',
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
            ListTile(
              leading: Image.network(
                  'https://i.pinimg.com/originals/f3/0f/e9/f30fe940704b9f5e35ce56d4c2030c44.gif'),
              title: Text('Jumping Jacks'),
              subtitle: Text(
                  'A full-body exercise that increases cardiovascular fitness.'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomTimerPage(
                      exerciseName: 'Jumping Jacks',
                      defaultDuration: 30,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: Image.network(
                  'https://i.pinimg.com/564x/20/f4/b1/20f4b1b1e2a10b87ddfd3fb1ac1d37c4.jpg'),
              title: Text('Push-Ups'),
              subtitle: Text('Build upper body strength with this exercise.'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomTimerPage(
                      exerciseName: 'Push-Ups',
                      defaultDuration: 45,
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: Image.network(
                  'https://i.pinimg.com/originals/88/c9/c4/88c9c4f624255b53e030283f7bdf66a3.gif'),
              title: Text('Plank'),
              subtitle: Text('Strengthen your core with this static exercise.'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CustomTimerPage(
                      exerciseName: 'Plank',
                      defaultDuration: 60,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}


class CustomTimerPage extends StatefulWidget {
  final String exerciseName;
  final int defaultDuration;

  const CustomTimerPage({
    Key? key,
    required this.exerciseName,
    required this.defaultDuration,
  }) : super(key: key);

  @override
  _CustomTimerPageState createState() => _CustomTimerPageState();
}

class _CustomTimerPageState extends State<CustomTimerPage> {
  Timer? _timer;
  double _progress = 1.0;
  int _remainingTime = 0;
  bool _isPaused = false;
  int currentExerciseDuration = 0;
  TextEditingController customTimerController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _startTimer(widget.defaultDuration);
  }


  void _startTimer(int durationInSeconds) {
    VibrateService.vibrateOnWarning();

    setState(() {
      _remainingTime = durationInSeconds;
      currentExerciseDuration = durationInSeconds;
      _progress = 1.0;
      _isPaused = false;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!_isPaused) {
        setState(() {
          if (_remainingTime > 0) {
            _remainingTime--;
            _progress = _remainingTime / currentExerciseDuration;
          } else {
            timer.cancel();
            VibrateService.vibrateOnCompletion();
          }
        });
      }
    });
  }

 
  void _pauseTimer() {
    setState(() {
      _isPaused = !_isPaused;
    });
  }


  void _restartTimer() {
    _timer?.cancel();
    _startTimer(currentExerciseDuration);
  }

  void _stopTimer() {
    if (_timer != null && _timer!.isActive) {
      _timer?.cancel();
      VibrateService.vibrateOnError();
      setState(() {
        _isPaused = false;
        _progress = 1.0;
        _remainingTime = 0;
      });
    }
  }

  
  String getExerciseGif(String exerciseName) {
    switch (exerciseName) {
      case 'Jumping Jacks':
        return 'https://i.pinimg.com/originals/f3/0f/e9/f30fe940704b9f5e35ce56d4c2030c44.gif';
      case 'Push-Ups':
        return 'https://i.pinimg.com/564x/20/f4/b1/20f4b1b1e2a10b87ddfd3fb1ac1d37c4.jpg';
      case 'Plank':
        return 'https://i.pinimg.com/originals/88/c9/c4/88c9c4f624255b53e030283f7bdf66a3.gif';
      default:
        return '';
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    customTimerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.exerciseName),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              flex: 1, 
              child: Center(
                child: Image.network(
                  getExerciseGif(widget.exerciseName),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              flex: 1, 
              child: Column(
                children: [
                  if (_remainingTime > 0) ...[
                    Center(
                      child: CircularPercentIndicator(
                        radius: 150.0,
                        lineWidth: 15.0,
                        percent: _progress,
                        center: Text(
                          (_remainingTime ~/ 60).toString().padLeft(2, '0') +
                              ":" +
                              (_remainingTime % 60).toString().padLeft(2, '0'),
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.black,
                          ),
                        ),
                        progressColor: Colors.green,
                        backgroundColor: Colors.grey[300]!,
                        circularStrokeCap: CircularStrokeCap.round,
                      ),
                    ),
                    SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: _pauseTimer,
                          child: Text(_isPaused ? 'Resume' : 'Pause'),
                        ),
                        ElevatedButton(
                          onPressed: _restartTimer,
                          child: Text('Restart'),
                        ),
                        ElevatedButton(
                          onPressed: _stopTimer,
                          child: Text('Stop'),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}


class VibrateService {
  static Future<void> vibrateOnWarning() async {
    if (await _canVibrate()) {
      Vibration.vibrate(duration: 500); 
    }
  }

  static Future<void> vibrateOnCompletion() async {
    if (await _canVibrate()) {
      Vibration.vibrate(
          pattern: [0, 1000, 500, 1000]); 
    }
  }

  static Future<void> vibrateOnError() async {
    if (await _canVibrate()) {
      Vibration.vibrate(duration: 300); 
    }
  }

  static Future<bool> _canVibrate() async {
    if (Platform.isAndroid || Platform.isIOS) {
      return await Vibration.hasVibrator() ?? false;
    } else {
      return false;
    }
  }
}