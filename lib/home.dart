import 'package:aj_song/nav.dart';
import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Nav(),
      backgroundColor: Colors.blue,
      appBar: AppBar(title: const Text('Hello'), backgroundColor: Colors.amber),
      body: Align(
        alignment: Alignment.topCenter,
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text('Hello'),
            const Text('Hello'),
            const Text('Hello'),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/about');
              },
              child: const Text('Go to About'),
            ),
          ],
        ),
      ),
    );
  }
}
