import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  await Hive.initFlutter();
  
  runApp(const ProviderScope(child: TweetProApp()));
}

class TweetProApp extends StatelessWidget {
  const TweetProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tweet Pro',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFF111714),
        fontFamily: 'Spline Sans',
      ),
      home: const SplashScreen(),
    );
  }
}
