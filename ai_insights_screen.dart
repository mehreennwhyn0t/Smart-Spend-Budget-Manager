import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/bottom_nav.dart';
import '../services/api_service.dart';

class AiInsightsScreen extends StatefulWidget {
  const AiInsightsScreen({super.key});

  @override
  State<AiInsightsScreen> createState() => _AiInsightsScreenState();
}

class _AiInsightsScreenState extends State<AiInsightsScreen> {
  bool _loadingPrediction = false;
  Map<String, dynamic>? _prediction;
  String? _predictionError;

  final _textCtrl = TextEditingController();

  final List<Map<String, dynamic>> _insights = [
    {
      'icon': Icons.restaurant,
      'color': Color(0xFFFF6B6B),
      'text': 'Cut dining out to save ₹1,200 this month.',
    },
    {
      'icon': Icons.directions_bus,
      'color': Color(0xFF29B6F6),
      'text': 'Your transport costs are 10% higher than last month — consider carpooling.',
    },
    {
      'icon': Icons.flag_rounded,
      'color': Color(0xFF66BB6A),
      'text': "You're on track to hit your savings goal 5 days earlier than expected.",
    },
  ];

  // Months for the chart x-axis
  final _months = ['JAN','FEB','MAR','APR','MAY','JUN','JUL','AUG'];
  // Mock predicted spending rates (from ML output)
  final _rates = [0.2, 0.3, 0.4, 0.35, 0.55, 0.6, 0.8, 0.65];

  @override
  void initState() {
    super.initState();
    _fetchPrediction();
  }

  Future<void> _fetchPrediction() async {
    setState(() { _loadingPrediction = true; _predictionError = null; });
    try {
      final result = await ApiService.getPrediction(userId: 'current_user');
      if (mounted) setState(() => _prediction = result);
    } catch (e) {
      if (mounted) setState(() => _predictionError = e.toString());
    } finally {
      if (mounted) setState(() => _loadingPrediction = false);
    }
  }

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
                  _buildPredictionChart(),
                  const SizedBox(height: 24),
                  _buildPredictionSummary(),
                  const SizedBox(height: 24),
                  _buildInsightsSection(),
                  const SizedBox(height: 24),
                  _buildAskAI(),
                  const SizedBox(height: 24),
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
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left,
                  color: Colors.white, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
            const Expanded(
              child: Text('AI Insights',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600)),
            ),
            const Icon(Icons.more_horiz, color: Colors.white),
            const SizedBox(width: 8),
          ],
        ),
      ),
    ),
  );

  Widget _buildPredictionChart() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10)],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Predicted Spending Rate',
            style: TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600,
                color: AppTheme.textDark)),
        const SizedBox(height: 16),
        SizedBox(
          height: 160,
          child: CustomPaint(
            size: Size.infinite,
            painter: _PredictionChartPainter(_rates),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _months.map((m) => Text(m,
              style: const TextStyle(
                  fontSize: 9, color: AppTheme.textLight))).toList(),
        ),
      ],
    ),
  );

  Widget _buildPredictionSummary() {
    if (_loadingPrediction) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_predictionError != null) {
      return Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.orange.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.warning_amber, color: Colors.orange),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'ML service unavailable. Using mock data. Error: $_predictionError',
                style: const TextStyle(fontSize: 12, color: Colors.orange),
              ),
            ),
            TextButton(onPressed: _fetchPrediction, child: const Text('Retry')),
          ],
        ),
      );
    }

    final pred = _prediction;
    final income    = pred?['income']           ?? 52548;
    final expenses  = pred?['predicted_expenses']?? 40300;
    final savings   = pred?['predicted_savings'] ?? 12248;
    final savRate   = pred?['savings_rate']      ?? 23.3;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome,
                  color: AppTheme.primary, size: 18),
              const SizedBox(width: 8),
              const Text('Next Month Forecast',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700,
                      color: AppTheme.textDark)),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.refresh,
                    color: AppTheme.textMedium, size: 18),
                onPressed: _fetchPrediction,
              ),
            ],
          ),
          const SizedBox(height: 12),
          _forecastRow('Estimated Income',
              'PKR ${_fmt(income)}', AppTheme.income),
          _forecastRow('Predicted Expenses',
              'PKR ${_fmt(expenses)}', AppTheme.expense),
          _forecastRow('Predicted Savings',
              'PKR ${_fmt(savings)}', AppTheme.primary),
          _forecastRow('Savings Rate',
              '${savRate.toStringAsFixed(1)}%',
              savRate >= 20 ? AppTheme.income : AppTheme.warning),
          const Divider(height: 24),
          // Category breakdown if available
          if (pred != null && pred['categories'] != null) ...[
            const Text('Category Breakdown',
                style: TextStyle(
                    fontSize: 13, fontWeight: FontWeight.w600,
                    color: AppTheme.textDark)),
            const SizedBox(height: 8),
            ...(pred['categories'] as Map<String, dynamic>)
                .entries
                .take(5)
                .map((e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key,
                          style: const TextStyle(
                              fontSize: 12, color: AppTheme.textMedium)),
                      Text('PKR ${_fmt(e.value)}',
                          style: const TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600,
                              color: AppTheme.textDark)),
                    ],
                  ),
                )),
          ],
        ],
      ),
    );
  }

  Widget _forecastRow(String label, String value, Color color) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 13, color: AppTheme.textMedium)),
        Text(value,
            style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: color)),
      ],
    ),
  );

  Widget _buildInsightsSection() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text("AI's Financial Advice",
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w700,
              color: AppTheme.textDark)),
      const SizedBox(height: 12),
      ..._insights.map((ins) => Container(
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
            Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                color: (ins['color'] as Color).withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(ins['icon'] as IconData,
                  color: ins['color'] as Color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(ins['text'] as String,
                  style: const TextStyle(
                      fontSize: 13, color: AppTheme.textDark,
                      height: 1.4)),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: AppTheme.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.auto_awesome,
                  color: AppTheme.primary, size: 16),
            ),
          ],
        ),
      )),
    ],
  );

  Widget _buildAskAI() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      const Text('Ask AI',
          style: TextStyle(
              fontSize: 16, fontWeight: FontWeight.w700,
              color: AppTheme.textDark)),
      const SizedBox(height: 8),
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: _textCtrl,
              decoration: const InputDecoration(
                hintText: 'e.g. Will I overspend next month?',
                prefixIcon: Icon(Icons.chat_bubble_outline,
                    color: AppTheme.primary),
              ),
            ),
          ),
          const SizedBox(width: 8),
          ElevatedButton(
            onPressed: () async {
              final q = _textCtrl.text.trim();
              if (q.isEmpty) return;
              // Hook into ApiService.askAI(q)
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Sending to AI...')),
              );
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(56, 52),
              padding: EdgeInsets.zero,
            ),
            child: const Icon(Icons.send_rounded, size: 20),
          ),
        ],
      ),
    ],
  );

  String _fmt(dynamic v) {
    final n = (v is num) ? v.toDouble() : double.tryParse(v.toString()) ?? 0;
    return n.toStringAsFixed(0).replaceAllMapped(
        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
  }
}

class _PredictionChartPainter extends CustomPainter {
  final List<double> rates;
  const _PredictionChartPainter(this.rates);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.primary
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()..color = AppTheme.primary;

    final dx = size.width / (rates.length - 1);

    final path = Path();
    for (int i = 0; i < rates.length; i++) {
      final x = i * dx;
      final y = size.height * (1 - rates[i]);
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
      // Draw dot
      canvas.drawCircle(Offset(x, y), 4, dotPaint);
      canvas.drawCircle(Offset(x, y), 2.5,
          Paint()..color = Colors.white);
    }
    canvas.drawPath(path, paint);

    // Y-axis labels
    final textStyle = const TextStyle(
        color: AppTheme.textLight, fontSize: 9);
    for (int i = 1; i <= 9; i++) {
      final y = size.height * (1 - i / 10);
      final tp = TextPainter(
        text: TextSpan(
            text: 'Rs${i * 10}', style: textStyle),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(0, y - 6));
    }
  }

  @override
  bool shouldRepaint(_) => false;
}
