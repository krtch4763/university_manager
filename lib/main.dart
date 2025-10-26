import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/university_provider.dart';
import 'screens/university_list_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) {
        final provider = UniversityProvider();
        provider.load();
        return provider;
      },
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: UniversityListScreen(),
      ),
    );
  }
}
