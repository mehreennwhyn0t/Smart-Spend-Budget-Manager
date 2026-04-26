import 'package:flutter/material.dart';
import '../main.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.white,
      elevation: 8,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _item(0, Icons.home_rounded, 'Home'),
            _item(1, Icons.bar_chart_rounded, 'Stats'),
            const SizedBox(width: 48), // FAB gap
            _item(2, Icons.account_balance_wallet_rounded, 'Wallet'),
            _item(3, Icons.person_rounded, 'Profile'),
          ],
        ),
      ),
    );
  }

  Widget _item(int idx, IconData icon, String label) {
    final active = currentIndex == idx;
    return GestureDetector(
      onTap: () => onTap(idx),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon,
              size: 24,
              color: active ? AppTheme.primary : AppTheme.textLight),
          const SizedBox(height: 2),
          Text(label,
              style: TextStyle(
                  fontSize: 10,
                  color: active ? AppTheme.primary : AppTheme.textLight,
                  fontWeight: active ? FontWeight.w600 : FontWeight.w400)),
        ],
      ),
    );
  }
}
