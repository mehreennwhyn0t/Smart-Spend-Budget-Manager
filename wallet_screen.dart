import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/bottom_nav.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  bool _showTransactions = true;

  final _transactions = [
    {'logo': '🔗', 'name': 'Upwork',   'date': 'Today',        'amount':  850.0, 'income': true},
    {'logo': '👤', 'name': 'Transfer', 'date': 'Yesterday',     'amount':   85.0, 'income': false},
    {'logo': 'P',  'name': 'Paypal',   'date': 'Jan 30, 2022',  'amount': 1406.0, 'income': true},
    {'logo': '▶',  'name': 'Youtube',  'date': 'Jan 16, 2022',  'amount':   11.99,'income': false},
  ];

  final _future = [
    {'logo': '▶', 'name': 'Youtube',     'date': 'Feb 28, 2022'},
    {'logo': '⚡', 'name': 'Electricity', 'date': 'Mar 28, 2022'},
    {'logo': '🏠', 'name': 'House Rent',  'date': 'Mar 31, 2022'},
    {'logo': '🎵', 'name': 'Spotify',     'date': 'Feb 28, 2022'},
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
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  _buildActionButtons(),
                  const SizedBox(height: 20),
                  _buildTabs(),
                  const SizedBox(height: 16),
                  if (_showTransactions) ..._buildTransactions()
                  else ..._buildFuturePayments(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 2,
        onTap: (i) {
          switch (i) {
            case 0: Navigator.pushReplacementNamed(context, '/home'); break;
            case 1: Navigator.pushReplacementNamed(context, '/statistics'); break;
            case 3: Navigator.pushReplacementNamed(context, '/profile'); break;
          }
        },
      ),
    );
  }

  Widget _buildHeader() => Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        colors: [AppTheme.primary, AppTheme.primaryDark],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    ),
    child: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 28),
        child: Column(
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left,
                      color: Colors.white, size: 28),
                  onPressed: () => Navigator.pop(context),
                ),
                const Expanded(
                  child: Text('Wallet',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600)),
                ),
                IconButton(
                  icon: const Icon(Icons.notifications_outlined,
                      color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text('Total Balance',
                style: TextStyle(color: Colors.white70, fontSize: 14)),
            const SizedBox(height: 4),
            const Text('PKR 2,548.00',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    ),
  );

  Widget _buildActionButtons() => Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      _actionBtn(Icons.add, 'Add'),
      _actionBtn(Icons.grid_view_rounded, 'Pay'),
      _actionBtn(Icons.send_rounded, 'Send'),
    ],
  );

  Widget _actionBtn(IconData icon, String label) => Column(
    children: [
      Container(
        width: 56, height: 56,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE5E7EB), width: 1.5),
          color: Colors.white,
        ),
        child: Icon(icon, color: AppTheme.textDark, size: 24),
      ),
      const SizedBox(height: 6),
      Text(label,
          style: const TextStyle(
              fontSize: 13, color: AppTheme.textMedium,
              fontWeight: FontWeight.w500)),
    ],
  );

  Widget _buildTabs() => Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(30),
      border: Border.all(color: const Color(0xFFE5E7EB)),
    ),
    child: Row(
      children: [
        _tab('Transactions', true),
        _tab('Future Payments', false),
      ],
    ),
  );

  Widget _tab(String label, bool isTransactions) {
    final active = _showTransactions == isTransactions;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _showTransactions = isTransactions),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: active ? AppTheme.primary : Colors.transparent,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Text(label,
              textAlign: TextAlign.center,
              style: TextStyle(
                  color: active ? Colors.white : AppTheme.textMedium,
                  fontWeight:
                      active ? FontWeight.w600 : FontWeight.w400,
                  fontSize: 13)),
        ),
      ),
    );
  }

  List<Widget> _buildTransactions() => _transactions.map((t) =>
    Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(t['logo'] as String,
                style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t['name'] as String,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600,
                        color: AppTheme.textDark)),
                Text(t['date'] as String,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textMedium)),
              ],
            ),
          ),
          Text(
            '${(t['income'] as bool) ? '+' : '-'} Rs ${(t['amount'] as double).toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 14, fontWeight: FontWeight.w600,
              color: (t['income'] as bool)
                  ? AppTheme.income
                  : AppTheme.expense,
            ),
          ),
        ],
      ),
    ),
  ).toList();

  List<Widget> _buildFuturePayments() => _future.map((f) =>
    Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(f['logo'] as String,
                style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(f['name'] as String,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w600,
                        color: AppTheme.textDark)),
                Text(f['date'] as String,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textMedium)),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              side: BorderSide(color: AppTheme.primary.withOpacity(0.4)),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              minimumSize: const Size(56, 32),
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
            child: const Text('Pay',
                style: TextStyle(color: AppTheme.primary, fontSize: 13)),
          ),
        ],
      ),
    ),
  ).toList();
}
