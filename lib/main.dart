import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart'; // ✅ Tambahan penting
import 'ui/menu_page.dart';

void main() {
  runApp(const MyEventPlannerApp());
}

class MyEventPlannerApp extends StatelessWidget {
  const MyEventPlannerApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Event Planner',
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFFFF5F7),
        primaryColor: const Color.fromARGB(255, 230, 179, 199),
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: const Color(0xFFFFAACC),
          secondary: const Color(0xFFFFC8DD),
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(fontFamily: 'Poppins'),
        ),
      ),

      // ✅ Tambahkan bagian ini untuk dukungan lokal (wajib untuk DatePicker)
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('id', 'ID'), // Bahasa Indonesia
        Locale('en', 'US'), // Bahasa Inggris (default)
      ],

      home: const MenuPage(),
    );
  }
}
