import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../data/hive_data_store.dart';
import '../models/task.dart';
import '../view/home/home_view.dart';
import '../view/home/splash_screen.dart';

Future<void> main() async {
  await Hive.initFlutter();

  Hive.registerAdapter<Task>(TaskAdapter());

  var box = await Hive.openBox<Task>("tasksBox");

  box.values.forEach((task) {
    if (task.createdAtTime.day != DateTime.now().day) {
      task.delete();
    } else {}
  });

  runApp(BaseWidget(child: const MyApp()));
}

class BaseWidget extends InheritedWidget {
  BaseWidget({Key? key, required this.child}) : super(key: key, child: child);
  final HiveDataStore dataStore = HiveDataStore();
  final Widget child;

  static BaseWidget of(BuildContext context) {
    final base = context.dependOnInheritedWidgetOfExactType<BaseWidget>();
    if (base != null) {
      return base;
    } else {
      throw StateError('Could not find ancestor widget of type BaseWidget');
    }
  }

  @override
  bool updateShouldNotify(covariant InheritedWidget oldWidget) {
    return false;
  }
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => MyAppState();

  static MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>()!;
}

class MyAppState extends State<MyApp> {
  ThemeData _theme = ThemeData.light().copyWith(
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Colors.black,
        fontSize: 45,
        fontWeight: FontWeight.bold,
      ),
      bodyLarge: TextStyle(
        color: Colors.grey,
        fontSize: 16,
        fontWeight: FontWeight.w300,
      ),
      headlineMedium: TextStyle(
        color: Colors.black,
        fontSize: 21,
      ),
      headlineSmall: TextStyle(
        color: Color.fromARGB(255, 234, 234, 234),
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      bodyMedium: TextStyle(
        color: Colors.grey,
        fontSize: 17,
      ),
      titleSmall: TextStyle(
        color: Colors.black,
        fontSize: 16,
      ),
      titleMedium: TextStyle(
        color: Colors.black,
        fontWeight: FontWeight.w500,
      ),
      displayLarge: TextStyle(
        fontSize: 40,
        color: Colors.black,
        fontWeight: FontWeight.w300,
      ),
    ),
  );

  void toggleTheme(bool isDarkMode) {
    setState(() {
      _theme = isDarkMode ? ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        cardColor: const Color(0xFF1E1E1E),
        dividerColor: const Color(0xFF333333),
        iconTheme: const IconThemeData(color: Colors.white),
        highlightColor: Colors.grey.shade800,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Colors.white,
            fontSize: 45,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.w300,
          ),
          headlineMedium: TextStyle(
            color: Colors.white,
            fontSize: 21,
          ),
          headlineSmall: TextStyle(
            color: Color.fromARGB(255, 234, 234, 234),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          bodyMedium: TextStyle(
            color: Colors.grey,
            fontSize: 17,
          ),
          titleSmall: TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
          titleMedium: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
          displayLarge: TextStyle(
            fontSize: 40,
            color: Colors.white,
            fontWeight: FontWeight.w300,
          ),
        ),
      ) : ThemeData.light().copyWith(
        scaffoldBackgroundColor: Colors.white,
        cardColor: Colors.white,
        dividerColor: Colors.grey.shade300,
        iconTheme: const IconThemeData(color: Colors.black),
        highlightColor: Colors.grey.shade100,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(
            color: Colors.black,
            fontSize: 45,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(
            color: Colors.grey,
            fontSize: 16,
            fontWeight: FontWeight.w300,
          ),
          headlineMedium: TextStyle(
            color: Colors.black,
            fontSize: 21,
          ),
          headlineSmall: TextStyle(
            color: Color.fromARGB(255, 234, 234, 234),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          bodyMedium: TextStyle(
            color: Colors.grey,
            fontSize: 17,
          ),
          titleSmall: TextStyle(
            color: Colors.black,
            fontSize: 16,
          ),
          titleMedium: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
          displayLarge: TextStyle(
            fontSize: 40,
            color: Colors.black,
            fontWeight: FontWeight.w300,
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'khatwa',
      theme: _theme,
      home: const SplashScreen(),
    );
  }
}