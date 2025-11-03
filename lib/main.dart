import 'package:artist_card/pages/main_page.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Supabase connection here
  await Supabase.initialize(
    url: 'https://akhpjytrmkrnkrvdjrek.supabase.co', 
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFraHBqeXRybWtybmtydmRqcmVrIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjIwNjA2OTksImV4cCI6MjA3NzYzNjY5OX0.YKzs0phgRcGCOrJPQc_Y4CAHMnhmMTCMEh4GGcbnJaA', // 👈 paste your anon public key here
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Artist Cards Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const MainPage(), // 👈 this is your UI page
    );
  }
}