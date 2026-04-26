import 'package:flutter/material.dart';
import '../main.dart';

class ExpenseListItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String name;
  final String date;
  final double amount;
  final bool isIncome;

  const ExpenseListItem({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.name,
    required this.date,
    required this.amount,
    this.isIncome = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textDark)),
                const SizedBox(height: 2),
                Text(date,
                    style: const TextStyle(
                        fontSize: 12, color: AppTheme.textMedium)),
              ],
            ),
          ),
          Text(
            '${isIncome ? '+' : '-'} PKR ${amount.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isIncome ? AppTheme.income : AppTheme.expense,
            ),
          ),
        ],
      ),
    );
  }
}
