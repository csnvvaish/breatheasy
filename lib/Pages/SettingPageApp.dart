import 'package:breatheasy/Pages/MainHomePage.dart';

import 'package:flutter/material.dart';

class SettingsPageApp extends StatefulWidget {
  @override
  _SettingsPageAppState createState() => _SettingsPageAppState();
}

class _SettingsPageAppState extends State<SettingsPageApp> {
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Settings Page App',
      theme: _isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: SettingsPage(
        isDarkMode: _isDarkMode,
        onDarkModeChanged: (value) {
          setState(() {
            _isDarkMode = value;
          });
        },
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  final bool isDarkMode;
  final ValueChanged<bool> onDarkModeChanged;

  const SettingsPage({
    required this.isDarkMode,
    required this.onDarkModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MainHomePage()),
            );
          },
        ),
        title: Text('Settings'),
        backgroundColor: Colors.lightBlueAccent,
      ),
      body: ListView(
        children: <Widget>[
          SettingsSection(
            title: 'Account',
            children: <Widget>[
              SettingsTile(
                title: 'Username',
                subtitle: 'john_doe',
                leading: Icon(Icons.person),
                onTap: () {},
              ),
              SettingsTile(
                title: 'Email',
                subtitle: 'john_doe@example.com',
                leading: Icon(Icons.email),
                onTap: () {},
              ),
              SettingsTile(
                title: 'Logout',
                leading: Icon(Icons.logout),
                onTap: () {
                  _showLogoutDialog(context);
                },
              ),
            ],
          ),
          SettingsSection(
            title: 'Preferences',
            children: <Widget>[
              SettingsTile.switchTile(
                title: 'Dark Mode',
                leading: Icon(Icons.dark_mode),
                switchValue: isDarkMode,
                onToggle: onDarkModeChanged,
              ),
            ],
          ),
          SettingsSection(
            title: 'Support',
            children: <Widget>[
              SettingsTile(
                title: 'Feedback',
                leading: Icon(Icons.feedback),
                onTap: () {
                  _showFeedbackDialog(context);
                },
              ),
              SettingsTile(
                title: 'Report a Bug',
                leading: Icon(Icons.bug_report),
                onTap: () {
                  _showReportBugDialog(context);
                },
              ),
            ],
          ),
          SettingsSection(
            title: 'Privacy',
            children: <Widget>[
              SettingsTile(
                title: 'Privacy Policy',
                leading: Icon(Icons.security),
                onTap: () {},
              ),
              SettingsTile(
                title: 'Terms of Service',
                leading: Icon(Icons.description),
                onTap: () {},
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Logout'),
          content: Text('Are you sure you want to logout?'),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: Text('Logout'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showFeedbackDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Feedback'),
          content: TextField(
            decoration: InputDecoration(hintText: 'Enter your feedback'),
            maxLines: 5,
          ),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: Text('Submit'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showReportBugDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Report a Bug'),
          content: TextField(
            decoration: InputDecoration(hintText: 'Describe the issue'),
            maxLines: 5,
          ),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            ElevatedButton(
              child: Text('Submit'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}

class SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Text(
            title,
            style: TextStyle(
              color: Colors.blue,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ...children,
      ],
    );
  }
}

class SettingsTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Icon? leading;
  final GestureTapCallback? onTap;
  final bool isSwitchTile;
  final bool switchValue;
  final ValueChanged<bool>? onToggle;

  const SettingsTile({
    required this.title,
    this.subtitle,
    this.leading,
    this.onTap,
  })  : isSwitchTile = false,
        switchValue = false,
        onToggle = null;

  const SettingsTile.switchTile({
    required this.title,
    this.leading,
    required this.switchValue,
    required this.onToggle,
  })  : isSwitchTile = true,
        subtitle = null,
        onTap = null;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!) : null,
      leading: leading,
      trailing: isSwitchTile
          ? Switch(
              value: switchValue,
              onChanged: onToggle,
            )
          : null,
      onTap: onTap,
    );
  }
}