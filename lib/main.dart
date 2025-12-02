import 'package:aj_song/about.dart';
import 'package:aj_song/add_screen.dart';
import 'package:aj_song/change_color.dart';
import 'package:aj_song/contact.dart';
import 'package:aj_song/firebase_options.dart';
import 'package:aj_song/home.dart';
import 'package:aj_song/restaurant_screen.dart';
import 'package:aj_song/user.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:aj_song/image_slider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    print("Error init firebase: $e");
  }
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const Home(),
        '/about': (context) => const About(),
        '/contact': (context) => const Contact(),
        '/user': (context) => const UserPage(),
        '/changecolor': (context) => const ChangeColor(),
        '/imageslide': (context) => const ImageSlider(),
        '/restaurant': (context) => const RestaurantScreen(),
        '/addScreen': (context) => const AddScreen(),
      },
    );
  }
}
