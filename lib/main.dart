import 'package:flutter/material.dart';
import 'package:inspire_me/providers/qoute_provider.dart';
import 'package:inspire_me/screens/home.dart';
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
      providers: [
        ChangeNotifierProvider(create: (_) => QouteProvider()),
       
      ],
      child:const MyApp()
   ));
}


class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
         title: AppStrings.appTitle,
         home: MasterScreen(),
    );
  }
}