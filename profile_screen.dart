import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                children: [
                  _menuItem(Icons.person_add_outlined,
                      'Invite Friends', () {}),
                  _menuItem(Icons.info_outline,
                      'Account info', () {}),
                  _menuItem(Icons.manage_accounts_outlined,
                      'Personal profile', () {}),
                  _menuItem(Icons.message_outlined,
                      'Message center', () {}),
                  _menuItem(Icons.security_outlined,
                      'Login and security', () {}),
                  _menuItem(Icons.privacy_tip_outlined,
                      'Data and privacy', () {}),
                  const SizedBox(height: 8),
                  _menuItem(Icons.logout,
                      'Logout', () {
                    Navigator.pushNamedAndRemoveUntil(
                        context, '/login', (_) => false);
                  }, isDestructive: true),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNav(
        currentIndex: 3,
        onTap: (i) {
          switch (i) {
            case 0: Navigator.pushReplacementNamed(context, '/home'); break;
            case 1: Navigator.pushReplacementNamed(context, '/statistics'); break;
            case 2: Navigator.pushReplacementNamed(context, '/wallet'); break;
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
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(28),
        bottomRight: Radius.circular(28),
      ),
    ),
    child: SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 32),
        child: Column(
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text('Profile',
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
            const SizedBox(height: 16),
            CircleAvatar(
              radius: 42,
              backgroundColor: Colors.white.withOpacity(0.2),
              child: const CircleAvatar(
                radius: 38,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 40, color: AppTheme.primary),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Fatima Ehsan',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700)),
            const SizedBox(height: 4),
            Text('@fatimaehsan@gmail.com',
                style: TextStyle(
                    color: Colors.white.withOpacity(0.75), fontSize: 13)),
          ],
        ),
      ),
    ),
  );

  Widget _menuItem(IconData icon, String label, VoidCallback onTap,
      {bool isDestructive = false}) =>
      Container(
        margin: const EdgeInsets.only(bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: ListTile(
          leading: Icon(icon,
              color: isDestructive ? AppTheme.expense : AppTheme.primary,
              size: 22),
          title: Text(label,
              style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDestructive
                      ? AppTheme.expense
                      : AppTheme.textDark)),
          trailing: isDestructive
              ? null
              : const Icon(Icons.chevron_right,
                  color: AppTheme.textLight),
          onTap: onTap,
        ),
      );
}
