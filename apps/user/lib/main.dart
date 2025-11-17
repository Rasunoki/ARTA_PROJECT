import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_fonts/google_fonts.dart';
import 'landing_page.dart';
import 'landing_page_desktop.dart';
import 'dart:io' show Platform;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Helper to determine if we're on desktop
  bool get isDesktop {
    if (kIsWeb) return false;
    return Platform.isWindows || Platform.isMacOS || Platform.isLinux;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ARTA User',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: LayoutBuilder(
        builder: (context, constraints) {
          // Use desktop layout if on desktop platform OR if screen is wide enough
          if (isDesktop || constraints.maxWidth > 900) {
            return const LandingPageDesktop();
          }
          return const LandingPage();
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
