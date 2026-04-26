import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/expense_list_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  final List<Map<String, dynamic>> _recentExpenses = [
    {'icon': Icons.restaurant, 'color': Color(0xFFFF6B6B), 'name': 'Food And Drinks',
     'date': 'Today', 'amount': 850.0, 'isIncome': true},
    {'icon': Icons.shopping_bag, 'color': Color(0xFFFF9800), 'name': 'Shopping',
     'date': 'Yesterday', 'amount': 3850.0, 'isIncome': true},
    {'icon': Icons.directions_car, 'color': Color(0xFF29B6F6), 'name': 'Transportation',
     'date': 'Jan 30, 2022', 'amount': 1406.0, 'isIncome': true},
    {'icon': Icons.trending_up, 'color': Color(0xFF66BB6A), 'name': 'Investment',
     'date': 'Jan 16, 2022', 'amount': 10000.0, 'isIncome': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildExpenseHistory(),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _navIndex,
        onTap: (i) {
          setState(() => _navIndex = i);
          switch (i) {
            case 1: Navigator.pushNamed(context, '/statistics'); break;
            case 2: Navigator.pushNamed(context, '/wallet'); break;
            case 3: Navigator.pushNamed(context, '/profile'); break;
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/add-expense'),
        backgroundColor: AppTheme.primary,
        elevation: 4,
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppTheme.primary, AppTheme.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _greeting(),
                        style: TextStyle(
                            color: Colors.white.withOpacity(0.85), fontSize: 14),
                      ),
                      const Text(
                        'Fatima Ehsan',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w700),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined,
                        color: Colors.white, size: 26),
                    onPressed: () {},
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // Budget card
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total Budget ▲',
                            style: TextStyle(color: Colors.white70, fontSize: 13)),
                        Icon(Icons.more_horiz, color: Colors.white70),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text('PKR 52,548.00',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    // Progress bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 0.78,
                        minHeight: 6,
                        backgroundColor: Colors.white24,
                        valueColor: const AlwaysStoppedAnimation(Color(0xFFFFB74D)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        _budgetStat(Icons.arrow_downward, 'Income', 'PKR 70,840.00'),
                        const SizedBox(width: 24),
                        _budgetStat(Icons.arrow_upward, 'Expenses', 'PKR 55,284.00',
                            isExpense: true),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _budgetStat(IconData icon, String label, String value,
      {bool isExpense = false}) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: (isExpense ? Colors.red : Colors.green).withOpacity(0.25),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(icon, size: 14,
              color: isExpense ? Colors.redAccent : Colors.greenAccent),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: TextStyle(color: Colors.white60, fontSize: 11)),
            Text(value,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ],
    );
  }

  Widget _buildExpenseHistory() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Expense History',
                  style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.textDark)),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/statistics'),
                child: const Text('See all',
                    style: TextStyle(color: AppTheme.primary, fontSize: 13)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          ..._recentExpenses.map((e) => ExpenseListItem(
            icon: e['icon'],
            iconColor: e['color'],
            name: e['name'],
            date: e['date'],
            amount: e['amount'],
            isIncome: e['isIncome'],
          )),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/add-expense'),
            child: const Text('Add Expense'),
          ),
        ],
      ),
    );
  }

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning,';
    if (h < 17) return 'Good afternoon,';
    return 'Good evening,';
  }
}
