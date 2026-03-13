import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/recipe_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => RecipeProvider(),
      child: MaterialApp(
        title: 'Recipe Book',
        theme: ThemeData(
          primarySwatch: Colors.green,
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.green,
            foregroundColor: Colors.white,
            elevation: 2,
          ),
          textTheme: const TextTheme(
            headlineMedium: TextStyle(
              fontSize: 24,fontWeight: FontWeight.bold),
            bodyMedium: TextStyle(fontSize: 16),
            ),
         inputDecorationTheme: InputDecorationTheme(
           border: OutlineInputBorder(
             borderRadius: BorderRadius.circular(8),
           ),
         ),
        ),
        home: const HomeScreen(),
      ),
    );
  }
}