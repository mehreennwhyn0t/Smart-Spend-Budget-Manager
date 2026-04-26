import 'package:flutter/material.dart';
import '../main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure       = true;
  bool _loading       = false;
  String? _error;
  int _tab = 0; // 0=Login, 1=SignUp

  void _submit() async {
    setState(() { _loading = true; _error = null; });
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() { _loading = false; });
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              // Tab row
              Row(
                children: [
                  _tab_(0, 'Log in'),
                  const SizedBox(width: 24),
                  _tab_(1, 'Sign up'),
                ],
              ),
              const SizedBox(height: 36),

              if (_tab == 0) ..._loginForm() else ..._signupForm(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tab_(int idx, String label) {
    final active = _tab == idx;
    return GestureDetector(
      onTap: () => setState(() => _tab = idx),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 18,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              color: active ? AppTheme.primary : AppTheme.textMedium,
            ),
          ),
          const SizedBox(height: 4),
          Container(
            height: 2,
            width: 60,
            decoration: BoxDecoration(
              color: active ? AppTheme.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _loginForm() => [
    _label('Your Email'),
    TextField(
      controller: _emailCtrl,
      keyboardType: TextInputType.emailAddress,
      decoration: const InputDecoration(hintText: 'name@example.com'),
    ),
    const SizedBox(height: 16),
    _label('Password'),
    TextField(
      controller: _passwordCtrl,
      obscureText: _obscure,
      decoration: InputDecoration(
        hintText: '••••••••••',
        suffixIcon: IconButton(
          icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility,
              color: AppTheme.textLight),
          onPressed: () => setState(() => _obscure = !_obscure),
        ),
      ),
    ),
    if (_error != null) ...[
      const SizedBox(height: 8),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(_error!, style: const TextStyle(color: AppTheme.expense, fontSize: 12)),
          TextButton(
            onPressed: () {},
            child: const Text('Forgot password?',
                style: TextStyle(color: AppTheme.primary, fontSize: 12)),
          ),
        ],
      ),
    ] else ...[
      Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () {},
          child: const Text('Forgot password?',
              style: TextStyle(color: AppTheme.primary, fontSize: 13)),
        ),
      ),
    ],
    const SizedBox(height: 8),
    ElevatedButton(
      onPressed: _loading ? null : _submit,
      child: _loading
          ? const SizedBox(height: 20, width: 20,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
          : const Text('Continue'),
    ),
    const SizedBox(height: 20),
    Row(children: [
      const Expanded(child: Divider()),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Text('Or', style: TextStyle(color: AppTheme.textLight)),
      ),
      const Expanded(child: Divider()),
    ]),
    const SizedBox(height: 16),
    _socialBtn(icon: Icons.apple, label: 'Login with Apple'),
    const SizedBox(height: 12),
    _socialBtn(isGoogle: true, label: 'Login with Google'),
    const SizedBox(height: 24),
    Center(
      child: GestureDetector(
        onTap: () => setState(() => _tab = 1),
        child: RichText(
          text: TextSpan(
            text: "Don't have an account? ",
            style: const TextStyle(color: AppTheme.textMedium, fontSize: 14),
            children: [
              TextSpan(
                text: 'Sign up',
                style: const TextStyle(
                    color: AppTheme.primary, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    ),
  ];

  List<Widget> _signupForm() => [
    _label('Full Name'),
    const TextField(decoration: InputDecoration(hintText: 'Fatima Ehsan')),
    const SizedBox(height: 16),
    _label('Your Email'),
    const TextField(
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(hintText: 'name@example.com')),
    const SizedBox(height: 16),
    _label('Password'),
    TextField(
      obscureText: _obscure,
      decoration: InputDecoration(
        hintText: '••••••••••',
        suffixIcon: IconButton(
          icon: Icon(_obscure ? Icons.visibility_off : Icons.visibility,
              color: AppTheme.textLight),
          onPressed: () => setState(() => _obscure = !_obscure),
        ),
      ),
    ),
    const SizedBox(height: 16),
    _label('Monthly Income (PKR)'),
    const TextField(
        keyboardType: TextInputType.number,
        decoration: InputDecoration(hintText: '50,000')),
    const SizedBox(height: 16),
    _label('Persona Type'),
    DropdownButtonFormField<String>(
      decoration: const InputDecoration(),
      hint: const Text('Select your profile'),
      items: ['Student', 'Young Professional', 'Mid-Career Professional',
              'Family Person', 'Freelancer', 'Senior / Retired']
          .map((e) => DropdownMenuItem(value: e, child: Text(e)))
          .toList(),
      onChanged: (_) {},
    ),
    const SizedBox(height: 24),
    ElevatedButton(
      onPressed: _loading ? null : _submit,
      child: _loading
          ? const SizedBox(height: 20, width: 20,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
          : const Text('Create Account'),
    ),
    const SizedBox(height: 16),
    Center(
      child: GestureDetector(
        onTap: () => setState(() => _tab = 0),
        child: RichText(
          text: TextSpan(
            text: 'Already have an account? ',
            style: const TextStyle(color: AppTheme.textMedium, fontSize: 14),
            children: [
              TextSpan(
                text: 'Log in',
                style: const TextStyle(
                    color: AppTheme.primary, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    ),
  ];

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text,
        style: const TextStyle(
            fontSize: 13, fontWeight: FontWeight.w500,
            color: AppTheme.textDark)),
  );

  Widget _socialBtn({IconData? icon, bool isGoogle = false, required String label}) =>
      OutlinedButton(
        onPressed: () {},
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: const BorderSide(color: Color(0xFFE5E7EB)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isGoogle)
              const Text('G', style: TextStyle(fontSize: 18,
                  fontWeight: FontWeight.bold, color: Colors.redAccent))
            else
              Icon(icon, size: 20, color: AppTheme.textDark),
            const SizedBox(width: 10),
            Text(label,
                style: const TextStyle(
                    color: AppTheme.textDark, fontWeight: FontWeight.w500)),
          ],
        ),
      );
}
