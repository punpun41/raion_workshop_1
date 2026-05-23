import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:raion_workshop_1/screens/home_page.dart';
import 'package:raion_workshop_1/providers/product_provider.dart';


void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => ProductProvider(),
    child: const MyApp(),
  ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Raion Workshop 2',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
        fontFamily: GoogleFonts.quicksand().fontFamily,
      ),
      home: Homepage(),
    );
  }
}