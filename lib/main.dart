import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_match_of_day/firebase_options.dart';
import 'package:flutter_match_of_day/screens/home.dart';
import 'package:flutter_match_of_day/screens/login_page.dart';
import 'package:flutter_match_of_day/screens/match_schedule.dart'; // Updated import
import 'package:flutter_match_of_day/screens/news_page.dart';
import 'package:flutter_match_of_day/screens/table_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    runApp(const MatchOfDayApp());
  } catch (e) {
    runApp(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text('Failed to initialize Firebase', 
                  style: TextStyle(color: Colors.red)),
        ),
      ),
      ),
    );
  }
}

class MatchOfDayApp extends StatelessWidget {
  const MatchOfDayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Match of the Day',
      theme: ThemeData(
        primarySwatch: Colors.red,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.red,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      home: const LoginPage(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/login': (context) => const LoginPage(),
        '/home': (context) {
          final args = ModalRoute.of(context)?.settings.arguments as String?;
          return Home(username: args ?? 'Fan');
        },
        '/matches': (context) => const MatchSchedulePage(),
        '/news': (context) => const NewsPage(),
        '/table': (context) => const TablePage(),
      },
    );
  }
}