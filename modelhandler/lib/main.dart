import 'package:flutter/material.dart';
import 'package:modelhandler/screen/chat_screen.dart';
import 'package:modelhandler/screen/login_screen.dart';
import 'package:modelhandler/screen/student_screen.dart';
import 'package:modelhandler/screen/user_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://fchxlpvdjevreamywvsv.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImZjaHhscHZkamV2cmVhbXl3dnN2Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4ODMzNTQsImV4cCI6MjA4NzQ1OTM1NH0.jRvJ88DDTyFUDGS5Xk2rLFU41cbGChTM62l5d3Hvmj4',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: ChatPage(username: 'Dennis gwapo'),
      debugShowCheckedModeBanner: false,
    );
  }
}
