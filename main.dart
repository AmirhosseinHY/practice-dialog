import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: HomeScreen());
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: TextButton(
          onPressed: () => showDialogBox(context),
          child: Text('click me'),
        ),
      ),
    );
  }
}

Future<void> showDialogBox(BuildContext context) {
  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        'Terms and Conditions',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      backgroundColor: Colors.white,
      content: RichText(
        text: TextSpan(
          style: TextStyle(color: Colors.black, fontSize: 18),
          children: [
            TextSpan(
              text:
                  'Terms of service (also known as terms of use and terms and conditions, commonly abbreviated as TOS or ToS, ToU or T&C) are the ',
            ),
            TextSpan(
              text: 'legal agreements',
              style: TextStyle(decoration: TextDecoration.underline),
            ),
            TextSpan(text: ' between a '),
            TextSpan(
              text: 'service provider',
              style: TextStyle(decoration: TextDecoration.underline),
            ),
            TextSpan(
              text:
                  ' and a person who wants to use that service. The person must agree to abide by the terms of service in order to use the offered service.',
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Cancel', style: TextStyle(color: Colors.grey)),
        ),
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Accept', style: TextStyle(color: Colors.blueAccent)),
        ),
      ],
    ),
  );
}
