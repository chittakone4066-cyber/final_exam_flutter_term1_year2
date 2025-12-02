import 'package:flutter/material.dart';

class Contact extends StatelessWidget {
  const Contact({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Contact')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.rectangle,
                ),
              ),
              SizedBox(width: 20),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.blue,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 20),
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
              ),
              // SizedBox(width: 20),
              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.pop(context, '/');
              //   },
              //   child: Text('Go to Home'),
              // ),
              // SizedBox(width: 20),
              // ElevatedButton(
              //   onPressed: () {
              //     Navigator.pop(context);
              //     Navigator.pushNamed(context, '/about');
              //   },
              //   child: Text('Go to About'),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
