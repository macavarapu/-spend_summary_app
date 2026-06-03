import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'viewmodels/spend_summary_viewmodel.dart';
import 'view/spend_summary_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SpendSummaryViewModel()),
      ],
      child: MaterialApp(
        title: 'Spend Summary',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF6366F1),
          ), // Indigo
          textTheme: GoogleFonts.outfitTextTheme(),
          useMaterial3: true,
        ),
        home: const SpendSummaryScreen(),
      ),
    );
  }
}
