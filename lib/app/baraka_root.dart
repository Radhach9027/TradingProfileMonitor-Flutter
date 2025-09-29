import 'package:baraka_mobile_assignment/features/portfolio/presentation/pages/portfolio_page.dart';
import 'package:flutter/material.dart';

class BarakaRoot extends StatelessWidget {
  const BarakaRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Baraka',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const Scaffold(body: PortfolioPage()),
    );
  }
}
