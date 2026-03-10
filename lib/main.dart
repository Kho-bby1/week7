import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/weather_view_model.dart';
import 'views/weather_home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => WeatherViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Week 7 Weather Practice',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Inter', // Ensure high-fidelity look
      ),
      home: const WeatherHomeScreen(),
    );
  }
}
