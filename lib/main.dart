import 'package:flutter/material.dart';
import 'package:inspire_me/providers/qoute_provider.dart';
import 'package:inspire_me/providers/theme_provider.dart';
import 'package:inspire_me/screens/home.dart';
import 'package:inspire_me/screens/login.dart';
import 'package:inspire_me/screens/master.dart';
import 'package:inspire_me/screens/splash.dart';
import 'package:inspire_me/utils/app_strings.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => QouteProvider()),ChangeNotifierProvider(create: (_) => ThemeProvider()),],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
     final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppStrings.appTitle,
      theme: ThemeData.light(), 
      darkTheme: ThemeData.dark(),
      themeMode: themeProvider.themeMode,
      home: MasterScreen(),
    );
  }
}
