import 'package:ecommerce/DBHelper/DBHelper.dart';
import 'package:ecommerce/provider/DBProvider.dart';
import 'package:ecommerce/provider/productprovider.dart';
import 'package:ecommerce/screen/home_screen.dart';
import 'package:ecommerce/screen/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ProductProvider()),
          ChangeNotifierProvider(create: (_) => DBProvider(dbHelper: DBHelper.getInstance))
        ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
          title: 'Flutter Demo',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: const SplashScreen()
      ),
    );
  }
}