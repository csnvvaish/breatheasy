import 'package:flutter/material.dart';

class GratitudeFormPage extends StatefulWidget {
  @override
  _GratitudeFormPageState createState() => _GratitudeFormPageState();
}

class _GratitudeFormPageState extends State<GratitudeFormPage> {
  TextEditingController gratitude1Controller = TextEditingController();
  TextEditingController gratitude2Controller = TextEditingController();
  TextEditingController gratitude3Controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xFFA3B1C8), // Dusty Blue
                  Color(0xFFB2E0C2),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.75,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30.0),
                  topRight: Radius.circular(30.0),
                ),
              ),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                SizedBox(height: 40),
                Text(
                  "What are you grateful for today?",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 10, 10, 10),
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 20),
                GratitudeInputField(
                  controller: gratitude1Controller,
                  hintText: "1. I'm grateful for...",
                ),
                GratitudeInputField(
                  controller: gratitude2Controller,
                  hintText: "2. I'm grateful for...",
                ),
                GratitudeInputField(
                  controller: gratitude3Controller,
                  hintText: "3. I'm grateful for...",
                ),
                Spacer(),
                Align(
                  alignment: Alignment.center,
                  child: IconButton(
                    icon: Icon(Icons.edit),
                    onPressed: () {},
                    color: Colors.black,
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class GratitudeInputField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;

  GratitudeInputField({required this.controller, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: TextField(
        controller: controller,
        style: TextStyle(color: Colors.black),
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(color: Colors.black),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: const Color.fromARGB(60, 94, 85, 85)),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.white, width: 1.0),
          ),
          border: InputBorder.none,
        ),
      ),
    );
  }
}