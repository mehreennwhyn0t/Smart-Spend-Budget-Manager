import 'package:flutter/material.dart';
import '../main.dart';
import '../services/api_service.dart';

class AddExpenseScreen extends StatefulWidget {
  const AddExpenseScreen({super.key});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  String _selectedCategory = 'Shopping';
  String _amount = '';
  DateTime _selectedDate = DateTime.now();
  String _invoiceNote = '';
  bool _loading = false;

  final List<Map<String, dynamic>> _categories = [
    {'name': 'Shopping',       'icon': Icons.shopping_bag,       'color': Color(0xFFFF9800)},
    {'name': 'Food & Drinks',  'icon': Icons.restaurant,         'color': Color(0xFFFF6B6B)},
    {'name': 'Transport',      'icon': Icons.directions_car,     'color': Color(0xFF29B6F6)},
    {'name': 'Healthcare',     'icon': Icons.medical_services,   'color': Color(0xFFEC407A)},
    {'name': 'Entertainment',  'icon': Icons.movie,              'color': Color(0xFF7E57C2)},
    {'name': 'Education',      'icon': Icons.school,             'color': Color(0xFF26A69A)},
    {'name': 'Investment',     'icon': Icons.trending_up,        'color': Color(0xFF66BB6A)},
    {'name': 'Bills',          'icon': Icons.receipt_long,       'color': Color(0xFFEF5350)},
    {'name': 'Miscellaneous',  'icon': Icons.more_horiz,         'color': Color(0xFF78909C)},
  ];

  void _appendDigit(String d) {
    setState(() {
      if (d == '⌫') {
        if (_amount.isNotEmpty) _amount = _amount.substring(0, _amount.length - 1);
      } else if (d == '.' && _amount.contains('.')) {
        return;
      } else {
        _amount += d;
      }
    });
  }

  Future<void> _saveExpense() async {
    if (_amount.isEmpty) return;
    setState(() => _loading = true);

    // Build payload matching what your ML API expects
    final payload = {
      'category': _selectedCategory,
      'amount': double.tryParse(_amount) ?? 0,
      'date': _selectedDate.toIso8601String(),
      'note': _invoiceNote,
    };

    try {
      // Save to Firestore (via your backend) — see api_service.dart
      await ApiService.addExpense(payload);
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e')));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cat = _categories.firstWhere(
        (c) => c['name'] == _selectedCategory,
        orElse: () => _categories[0]);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          _buildHeader(cat),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildForm(cat),
                  _buildNumpad(),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: ElevatedButton(
                      onPressed: _loading ? null : _saveExpense,
                      child: _loading
                          ? const SizedBox(height: 20, width: 20,
                              child: CircularProgressIndicator(
                                  color: Colors.white, strokeWidth: 2))
                          : const Text('Save Expense'),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(Map cat) => Container(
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
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 20),
        child: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left, color: Colors.white, size: 28),
              onPressed: () => Navigator.pop(context),
            ),
            const Expanded(
              child: Text('Add Expense',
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

  Widget _buildForm(Map cat) => Padding(
    padding: const EdgeInsets.all(20),
    child: Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _formLabel('NAME'),
          // Category dropdown
          GestureDetector(
            onTap: _showCategoryPicker,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: (cat['color'] as Color).withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(cat['icon'] as IconData,
                        color: cat['color'] as Color, size: 18),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(_selectedCategory,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w500)),
                  ),
                  const Icon(Icons.keyboard_arrow_down,
                      color: AppTheme.textMedium),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _formLabel('AMOUNT'),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.primary, width: 1.5),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _amount.isEmpty ? 'PK 0.00' : 'PK ${_amount}',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.w600,
                      color: AppTheme.textDark),
                ),
                TextButton(
                  onPressed: () => setState(() => _amount = ''),
                  child: const Text('Clear',
                      style: TextStyle(color: AppTheme.primary)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _formLabel('DATE'),
          GestureDetector(
            onTap: () async {
              final d = await showDatePicker(
                context: context,
                initialDate: _selectedDate,
                firstDate: DateTime(2020),
                lastDate: DateTime.now(),
              );
              if (d != null) setState(() => _selectedDate = d);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatDate(_selectedDate),
                      style: const TextStyle(fontSize: 14)),
                  const Icon(Icons.calendar_today_outlined,
                      color: AppTheme.textMedium, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _formLabel('INVOICE / NOTE'),
          GestureDetector(
            onTap: () async {
              final result = await showDialog<String>(
                context: context,
                builder: (_) => _NoteDialog(initial: _invoiceNote),
              );
              if (result != null) setState(() => _invoiceNote = result);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE5E7EB)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.add_circle_outline,
                      color: AppTheme.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    _invoiceNote.isEmpty ? 'Add Invoice / Note' : _invoiceNote,
                    style: TextStyle(
                        color: _invoiceNote.isEmpty
                            ? AppTheme.textLight
                            : AppTheme.textDark,
                        fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _formLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Text(text,
        style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppTheme.textMedium,
            letterSpacing: 0.8)),
  );

  Widget _buildNumpad() {
    final keys = [
      '1', '2', '3',
      '4', '5', '6',
      '7', '8', '9',
      '+*#', '0', '⌫',
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          childAspectRatio: 2.2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
        ),
        itemCount: keys.length,
        itemBuilder: (_, i) => _numKey(keys[i]),
      ),
    );
  }

  Widget _numKey(String label) => GestureDetector(
    onTap: () => _appendDigit(label),
    child: Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F7F9),
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: label == '⌫'
          ? const Icon(Icons.backspace_outlined,
              color: AppTheme.textMedium, size: 20)
          : Text(label,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textDark)),
    ),
  );

  void _showCategoryPicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Wrap(
          spacing: 12,
          runSpacing: 12,
          children: _categories.map((c) => GestureDetector(
            onTap: () {
              setState(() => _selectedCategory = c['name'] as String);
              Navigator.pop(context);
            },
            child: Chip(
              avatar: Icon(c['icon'] as IconData,
                  color: c['color'] as Color, size: 18),
              label: Text(c['name'] as String),
              backgroundColor: _selectedCategory == c['name']
                  ? AppTheme.primary.withOpacity(0.15)
                  : Colors.white,
              side: BorderSide(
                color: _selectedCategory == c['name']
                    ? AppTheme.primary
                    : const Color(0xFFE5E7EB),
              ),
            ),
          )).toList(),
        ),
      ),
    );
  }

  String _formatDate(DateTime d) =>
      '${_dow(d.weekday)}, ${d.day} ${_month(d.month)} ${d.year}';

  String _dow(int w) =>
      ['Mon','Tue','Wed','Thu','Fri','Sat','Sun'][w - 1];

  String _month(int m) =>
      ['Jan','Feb','Mar','Apr','May','Jun',
       'Jul','Aug','Sep','Oct','Nov','Dec'][m - 1];
}

class _NoteDialog extends StatefulWidget {
  final String initial;
  const _NoteDialog({required this.initial});

  @override
  State<_NoteDialog> createState() => _NoteDialogState();
}

class _NoteDialogState extends State<_NoteDialog> {
  late TextEditingController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = TextEditingController(text: widget.initial);
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text('Add Note'),
    content: TextField(
      controller: _ctrl,
      maxLines: 3,
      decoration: const InputDecoration(hintText: 'Enter a note...'),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
      ElevatedButton(
        onPressed: () => Navigator.pop(context, _ctrl.text),
        style: ElevatedButton.styleFrom(minimumSize: const Size(80, 40)),
        child: const Text('Save'),
      ),
    ],
  );
}
