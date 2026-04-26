import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/expense_list_item.dart';

class StatisticsScreen extends StatefulWidget {
  const StatisticsScreen({super.key});

  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen> {
  int _periodIdx = 0; // Day/Week/Month/Year
  bool _showExpense = true;

  final _periods = ['Day', 'Week', 'Month', 'Year'];

  final _topSpending = [
    {'icon': Icons.restaurant,    'color': Color(0xFFFF6B6B), 'name': 'Food And Drinks',  'date': 'Jan 12, 2022'},
    {'icon': Icons.directions_car,'color': Color(0xFF29B6F6), 'name': 'Transportation',   'date': 'Yesterday'},
    {'icon': Icons.shopping_bag,  'color': Color(0xFFFF9800), 'name': 'Shopping',          'date': 'Jan 16, 2022'},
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildChart(),
                  const SizedBox(height: 24),
                  _buildTopSpending(),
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
                  child: Text('Statistics',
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
            // Period selector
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
                        child: Text(
                          _periods[i],
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: active ? AppTheme.primary : Colors.white,
                            fontWeight: active
                                ? FontWeight.w700
                                : FontWeight.w400,
                            fontSize: 13,
                          ),
                        ),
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

  Widget _buildChart() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10, offset: const Offset(0, 2))],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('PKR 1,230',
                style: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w700,
                    color: AppTheme.textDark)),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Text(_showExpense ? 'Expense' : 'Income',
                      style: const TextStyle(fontSize: 13)),
                  const SizedBox(width: 4),
                  const Icon(Icons.keyboard_arrow_down, size: 16),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Simple line chart placeholder
        SizedBox(
          height: 140,
          child: CustomPaint(
            size: Size.infinite,
            painter: _SimpleLinePainter(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: ['Mar','Apr','May','Jun','Jul','Aug','Sep']
              .map((m) => Text(m,
                  style: const TextStyle(
                      fontSize: 11, color: AppTheme.textLight)))
              .toList(),
        ),
      ],
    ),
  );

  Widget _buildTopSpending() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text('Top Spending',
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.w700,
                  color: AppTheme.textDark)),
          IconButton(
            icon: const Icon(Icons.tune, color: AppTheme.textMedium, size: 20),
            onPressed: () {},
          ),
        ],
      ),
      const SizedBox(height: 8),
      ..._topSpending.asMap().entries.map((entry) {
        final e = entry.value;
        final isActive = entry.key == 1;
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: isActive ? AppTheme.primary : Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: isActive
                ? [BoxShadow(color: AppTheme.primary.withOpacity(0.3),
                    blurRadius: 12, offset: const Offset(0, 4))]
                : [BoxShadow(color: Colors.black.withOpacity(0.04),
                    blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Row(
            children: [
              Container(
                width: 42, height: 42,
                decoration: BoxDecoration(
                  color: (isActive ? Colors.white : (e['color'] as Color))
                      .withOpacity(isActive ? 0.2 : 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(e['icon'] as IconData,
                    color: isActive
                        ? Colors.white
                        : (e['color'] as Color),
                    size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e['name'] as String,
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w600,
                            color: isActive ? Colors.white : AppTheme.textDark)),
                    Text(e['date'] as String,
                        style: TextStyle(
                            fontSize: 12,
                            color: isActive
                                ? Colors.white70
                                : AppTheme.textMedium)),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
      const SizedBox(height: 16),
      ElevatedButton(
        onPressed: () => Navigator.pushNamed(context, '/breakdown'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primary.withOpacity(0.1),
          foregroundColor: AppTheme.primary,
          elevation: 0,
        ),
        child: const Text('View Full Breakdown'),
      ),
    ],
  );
}

class _SimpleLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primary
      ..strokeWidth = 2.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [
          AppTheme.primary.withOpacity(0.3),
          AppTheme.primary.withOpacity(0.0),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    // Mock data points
    final pts = [0.6, 0.25, 0.2, 0.35, 1.0, 0.65, 0.55, 0.5];
    final dx = size.width / (pts.length - 1);

    final path = Path();
    for (int i = 0; i < pts.length; i++) {
      final x = i * dx;
      final y = size.height * (1 - pts[i]);
      if (i == 0) path.moveTo(x, y);
      else {
        final prev = Offset((i - 1) * dx, size.height * (1 - pts[i - 1]));
        final cur  = Offset(x, y);
        final cp1  = Offset(prev.dx + dx / 3, prev.dy);
        final cp2  = Offset(cur.dx - dx / 3, cur.dy);
        path.cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, cur.dx, cur.dy);
      }
    }

    // Fill
    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, paint);

    // Highlight dot on peak
    final dotX = 4 * dx;
    final dotY = size.height * (1 - pts[4]);
    canvas.drawCircle(Offset(dotX, dotY), 6, Paint()..color = AppTheme.primary);
    canvas.drawCircle(Offset(dotX, dotY), 4, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_) => false;
}
