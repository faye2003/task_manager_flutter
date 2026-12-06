import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestionnary_task/pages/old_pages/formulaire.dart';
import 'package:gestionnary_task/auth/login.dart';
import 'package:gestionnary_task/auth/register.dart';
import 'package:gestionnary_task/pages/old_pages/task_page.dart';
// import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pages/home.dart';
// import 'widgets/task_list.dart';


void main() {
  runApp(
    const ProviderScope(child: MyApp())
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF635BFF),
          brightness: Brightness.dark,
        ),
        textTheme: TextTheme(
          displayLarge: const TextStyle(
            fontSize: 72,
            fontWeight: FontWeight.bold,
          ),
          titleLarge: GoogleFonts.oswald(
            fontSize: 30,
            fontStyle: FontStyle.italic,
          ),
          bodyMedium: GoogleFonts.merriweather(),
          displaySmall: GoogleFonts.pacifico(),
        ),
      ),

      initialRoute: '/login',
      routes: {
        '/login' : (context) => const Login(),
        '/register' : (context) => const Register(),
        '/home' :(context) => const MyHomePage(),
        // '/list' : (context) => const ListTask(
          
        // ),
        '/test' : (context) => MyCustomForm(),
        '/count' : (context) => TaskHomeScreen(),
      },
    );
  }
}