import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'dashboard_view.dart';
import 'features/ads/controllers/ads_controller.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AdsController()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Revo Dashboard',
   //   builder: (context, child) => ResponsiveBreakpoints.builder(
     //   child: child!,
        // breakpoints: [
        //   const Breakpoint(start: 0, end: 450, name: MOBILE),
        //   const Breakpoint(start: 451, end: 800, name: TABLET),
        //   const Breakpoint(start: 801, end: 1920, name: DESKTOP),
        //   const Breakpoint(start: 1921, end: double.infinity, name: '4K'),
        // ],
     // ),
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F1E),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
          surface: const Color(0xFF1A1A2E),
        ),
        fontFamily: 'Inter',
      ),
      home: const DashboardView(),
    );
  }
}
