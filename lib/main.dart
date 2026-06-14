import 'package:flutter/material.dart';
import 'package:library_holistic_flutter_app/Providers/book_provider.dart';
import 'package:library_holistic_flutter_app/Providers/sign_provider.dart';
import 'package:library_holistic_flutter_app/Screens/sign_in_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (prov) => BookProvider()),
        ChangeNotifierProvider(create: (prov) => SignProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SignInScreen(),
      ),
    );
  }
}
