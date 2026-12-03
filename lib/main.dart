import 'package:flutter/material.dart';
import 'package:real_estate_ui/pages/onboarding/onboarding_page.dart';

void main() {
  runApp(const RealEstateApp());
}

class RealEstateApp extends StatelessWidget {
  const RealEstateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Real Estate App',
      home: const OnboardingPage(),
    );
  }
}