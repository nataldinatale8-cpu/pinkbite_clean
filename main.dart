import 'package:flutter/material.dart';

void main() {
  runApp(const PinkBiteApp());
}

class PinkBiteApp extends StatelessWidget {
  const PinkBiteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PinkBite',
      theme: ThemeData(primarySwatch: Colors.pink),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomePage()),
      );
    });

    return const Scaffold(
      backgroundColor: Colors.pink,
      body: Center(
        child: Text(
          '🍰 PinkBite',
          style: TextStyle(fontSize: 32, color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('محلات الحلويات القريبة')),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.store),
            title: Text('حلويات الأمل'),
            subtitle: Text('يبعد 1.2 كم'),
          ),
          ListTile(
            leading: Icon(Icons.store),
            title: Text('حلويات المدينة'),
            subtitle: Text('يبعد 2.5 كم'),
          ),
          ListTile(
            leading: Icon(Icons.store),
            title: Text('كيك الأحلام'),
            subtitle: Text('يبعد 3.1 كم'),
          ),
        ],
      ),
    );
  }
}
