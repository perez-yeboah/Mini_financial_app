import 'package:flutter/material.dart';
import 'screens/dashboard_screen.dart';
import 'screens/investments_screen.dart';
import 'screens/transaction_screen.dart';
import 'screens/profile_screen.dart';

void main() {
  runApp(const MiniFinancialApp());
}

class MiniFinancialApp extends StatefulWidget {
  const MiniFinancialApp({super.key});

  @override
  State<MiniFinancialApp> createState() => _MiniFinancialAppState();
}

class _MiniFinancialAppState extends State<MiniFinancialApp> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    DashboardScreen(),
    InvestmentsScreen(),
    TransactionsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mini Financial App',
      theme: ThemeData(primarySwatch: Colors.blue, fontFamily: 'Roboto'),
      home: Scaffold(
        body: _screens[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() => _currentIndex = index);
          },
          selectedItemColor: Colors.blueAccent,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.trending_up),
              label: 'Invest',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.history),
              label: 'History',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
