import 'package:flutter/material.dart';

class ProfileForm extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0E6),
      appBar: AppBar(
        title: Text('Profile'),
        backgroundColor: Color(0xFFA3B1C8),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                SizedBox(height: 30),
                CircleAvatar(
                  radius: 60,
                  backgroundColor: Color(0xFFA3B1C8),
                  child: IconButton(
                    icon: Icon(Icons.add),
                    color: Colors.black,
                    onPressed: () {},
                  ),
                ),
                SizedBox(height: 20),
                buildTextField('Username'),
                SizedBox(height: 10),
                buildTextField('Gender'),
                SizedBox(height: 10),
                buildTextField('Age'),
                SizedBox(height: 10),
                buildTextField('Date of Birth'),
                SizedBox(height: 10),
                buildTextField('Mobile Number'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildTextField(String label) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: Colors.black),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.black),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}