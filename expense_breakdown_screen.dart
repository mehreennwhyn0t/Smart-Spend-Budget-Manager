import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/bottom_nav.dart';

class ExpenseBreakdownScreen extends StatefulWidget {
  const ExpenseBreakdownScreen({super.key});

  @override
  State<ExpenseBreakdownScreen> createState() => _ExpenseBreakdownScreenState();
}

class _ExpenseBreakdownScreenState extends State<ExpenseBreakdownScreen> {
  int _periodIdx = 0;
  final _periods = ['Day', 'Week', 'Month', 'Year'];

  final _bars = [
    {"name": "McDonald's",    "value": 58635.0, "color": Color(0xFFFF6B6B)},
    {"name": "Shopping",      "value": 74779.0, "color": Color(0xFFFF9800)},
    {"name": "eBay",          "value": 19027.0, "color": Color(0xFF7E57C2)},
    {"name": "Transportation","value": 43887.0, "color": Color(0xFF29B6F6)},
    {"name": "Apple",         "value":  8142.0, "color": Color(0xFF66BB6A)},
  ];

  final _summaryCards = [
    {
      'icon': Icons.account_balance_wallet,
      'title': 'Budget Remaining',
      'value': 'Rs 7,700 left of Rs 50,000',
      'sub': '15% remaining',
      'progress': 0.15,
      'color': Color(0xFFFF9800),
    },
    {
      'icon': Icons.bar_chart,
      'title': 'Budget Summary',
      'value': '3 of 5 categories under budget',
      'sub': '⚠ 2 categories near limit',
      'progress': null,
      'color': AppTheme.primary,
    },
    {
      'icon': Icons.trending_up,
      'title': 'Monthly Spending',
      'value': 'Rs 42,300',
      'sub': '📈 +12% vs last month',
      'progress': null,
      'color': AppTheme.expense,
    },
    {
      'icon': Icons.savings,
      'title': 'Savings Rate',
      'value': 'Rs 15,000 / Rs 20,000',
      'sub': 'On track – 75% reached',
      'progress': 0.75,
      'color': AppTheme.income,
    },
  ];

  bool _showBreakdown = true;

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () => setState(() => _showBreakdown = true),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _showBreakdown
                              ? AppTheme.primary
                              : Colors.white,
                          foregroundColor: _showBreakdown
                              ? Colors.white
                              : AppTheme.textMedium,
                          minimumSize: const Size(120, 40),
                          elevation: 0,
                        ),
                        child: const Text('Breakdown'),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: () => setState(() => _showBreakdown = false),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: !_showBreakdown
                              ? AppTheme.primary
                              : Colors.white,
                          foregroundColor: !_showBreakdown
                              ? Colors.white
                              : AppTheme.textMedium,
                          minimumSize: const Size(120, 40),
                          elevation: 0,
                        ),
                        child: const Text('Summary'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (_showBreakdown) _buildBreakdown()
                  else _buildSummary(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 1,
        onTap: (i) {
          switch (i) {
            case 0: Navigator.pushReplacementNamed(context, '/home'); break;
            case 2: Navigator.pushReplacementNamed(context, '/wallet'); break;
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
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 16),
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
                  child: Text('Expense Breakdown',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w600)),
                ),
                IconButton(
                  icon: const Icon(Icons.upload_outlined,
                      color: Colors.white, size: 22),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(30),
              ),
              child: Row(
                children: List.generate(_periods.length, (i) {
                  final active = i == _periodIdx;
                  return Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _periodIdx = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: active ? Colors.white : Colors.transparent,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Text(_periods[i],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: active ? AppTheme.primary : Colors.white,
                              fontWeight: active
                                  ? FontWeight.w700
                                  : FontWeight.w400,
                              fontSize: 13,
                            )),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _buildBreakdown() {
    final maxVal = _bars.map((b) => b['value'] as double).reduce(
        (a, b) => a > b ? a : b);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Rs 26777',
            style: TextStyle(
                fontSize: 22, fontWeight: FontWeight.w700,
                color: AppTheme.textDark)),
        const SizedBox(height: 16),
        ..._bars.map((b) {
          final ratio = (b['value'] as double) / maxVal;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Row(
              children: [
                SizedBox(
                  width: 90,
                  child: Text(b['name'] as String,
                      style: const TextStyle(
                          fontSize: 12, color: AppTheme.textMedium),
                      overflow: TextOverflow.ellipsis),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: ratio,
                      minHeight: 20,
                      backgroundColor: const Color(0xFFF0FAF9),
                      valueColor: AlwaysStoppedAnimation(
                          b['color'] as Color),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  (b['value'] as double).toStringAsFixed(0),
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.textMedium),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: ['Mar','Apr','May','Jun','Jul','Aug','Sep']
              .map((m) => Text(m,
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.textLight)))
              .toList(),
        ),
      ],
    );
  }

  Widget _buildSummary() => Column(
    children: _summaryCards.map((card) => Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(card['title'] as String,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600,
                        color: AppTheme.textDark)),
                const SizedBox(height: 4),
                Text(card['value'] as String,
                    style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700,
                        color: card['color'] as Color)),
                const SizedBox(height: 4),
                Text(card['sub'] as String,
                    style: const TextStyle(
                        fontSize: 11, color: AppTheme.textMedium)),
                if (card['progress'] != null) ...[
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: card['progress'] as double,
                      minHeight: 6,
                      backgroundColor: Colors.grey.withOpacity(0.2),
                      valueColor: AlwaysStoppedAnimation(
                          card['color'] as Color),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: (card['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(card['icon'] as IconData,
                color: card['color'] as Color, size: 22),
          ),
        ],
      ),
    )).toList(),
  );
}
