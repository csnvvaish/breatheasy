
import 'package:breatheasy/Pages/CopingTechniquesPage.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(HydrationTracker());
}

class HydrationTracker extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Water Tracker',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: SelectGoalPage(),
    );
  }
}

class SelectGoalPage extends StatefulWidget {
  @override
  _SelectGoalPageState createState() => _SelectGoalPageState();
}

class _SelectGoalPageState extends State<SelectGoalPage> {
  double _selectedGoal = 8;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back), 
          onPressed: () {
            Navigator.pop(context); 
          },
        ),
        title: Text('Set Your Daily Water Goal'),
        backgroundColor: Colors.blue.shade900,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade100, Colors.blue.shade300],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(
                'How many glasses of water do you want to drink today?',
                style: TextStyle(fontSize: 20, color: Colors.blue.shade900),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              Slider(
                value: _selectedGoal,
                min: 4,
                max: 20,
                divisions: 16,
                label: _selectedGoal.round().toString(),
                activeColor: Colors.blue.shade800,
                onChanged: (value) {
                  setState(() {
                    _selectedGoal = value;
                  });
                },
              ),
              Text(
                'Selected Goal: ${_selectedGoal.round()} Glasses',
                style: TextStyle(fontSize: 24, color: Colors.blue.shade700),
              ),
              SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          HydrationHomePage(dailyGoal: _selectedGoal.round()),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                ),
                child: Text('Start Tracking'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


class HydrationHomePage extends StatefulWidget {
  final int dailyGoal;

  HydrationHomePage({required this.dailyGoal});

  @override
  _HydrationHomePageState createState() => _HydrationHomePageState();
}

class _HydrationHomePageState extends State<HydrationHomePage> with SingleTickerProviderStateMixin {
  double _waterIntake = 0.0;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 600),
      vsync: this,
    );
    _animation = Tween<double>(begin: 0, end: 1).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }

  void _addWater(double amount) {
    setState(() {
      _waterIntake += amount;
      if (_waterIntake >= widget.dailyGoal) {
        _showGoalReachedDialog();
      }
      _controller.forward(from: 0);
    });
  }

  void _showGoalReachedDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Goal Achieved!'),
          content: Text('Congratulations! You have finished your ${widget.dailyGoal} glasses of water for the day.'),
          actions: <Widget>[
            TextButton(
              child: Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => CopingTechniquesPage(),
              ),
            );
          },
        ),
        backgroundColor: Colors.blue.shade900,
        title: Text(
          'Water Tracker',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Glasses Drunk: ${_waterIntake.toStringAsFixed(0)} / ${widget.dailyGoal}',
              style: TextStyle(fontSize: 24, color: Colors.blue.shade900),
            ),
            SizedBox(height: 20),
            LinearProgressIndicator(
              value: _waterIntake / widget.dailyGoal,
              minHeight: 10,
              backgroundColor: Colors.blue.shade300,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade700),
            ),
            SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: widget.dailyGoal,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemBuilder: (context, index) {
                  return AnimatedBuilder(
                    animation: _animation,
                    builder: (context, child) {
                      return Opacity(
                        opacity: (index < _waterIntake) ? _animation.value : 0.3,
                        child: Icon(
                          Icons.local_drink,
                          size: 60,
                          color: Colors.blue.shade700,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => _addWater(1),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade800,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30.0),
                ),
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
              ),
              child: Text('+1 Glass'),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}