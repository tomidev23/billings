import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:catatan_pengeluaran/providers/expense_provider.dart';
import 'package:catatan_pengeluaran/screens/splash_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ExpenseProvider(),
      child: const CatatanPengeluaranApp(),
    ),
  );
}

class CatatanPengeluaranApp extends StatelessWidget {
  const CatatanPengeluaranApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catatan Pengeluaran',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}