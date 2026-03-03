import 'package:flutter/material.dart';
import 'package:fintrack/src/pages/dashboard/home_page.dart';
import 'package:fintrack/src/pages/accounts/accounts_page.dart';
import 'package:fintrack/src/pages/transactions/transactions_page.dart';
import 'package:fintrack/src/pages/budgets/budgets_page.dart';
import 'package:fintrack/src/pages/goals/goals_page.dart';
import 'package:fintrack/src/widgets/custom/bottom_nav_bar.dart';
import 'package:fintrack/src/constants/color_constants.dart';

class DashboardPage extends StatefulWidget {
  final String userName;
  final String userEmail;

  const DashboardPage({
    super.key,
    required this.userName,
    required this.userEmail,
  });

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const TransactionsPage(),
    const AccountsPage(),
    const BudgetsPage(),

  ];

  final List<BottomNavItem> _navItems = const [
    BottomNavItem(icon: Icons.home_outlined, label: 'Home'),
    BottomNavItem(icon: Icons.receipt_long_outlined, label: 'Transactions'),
    BottomNavItem(icon: Icons.account_balance_wallet_outlined, label: 'Accounts'),

    BottomNavItem(icon: Icons.flag_outlined, label: 'Goals'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: _navItems,
      ),
    );
  }
}