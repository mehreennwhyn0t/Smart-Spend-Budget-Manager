import 'dart:convert';
import 'package:http/http.dart' as http;

/// ─────────────────────────────────────────────────────────────
///  ApiService — connects Flutter to your FastAPI ML backend
///
///  BASE_URL: set this to your FastAPI server URL.
///  During development on the same machine:
///    Android emulator → http://10.0.2.2:8000
///    iOS simulator    → http://127.0.0.1:8000
///    Real device      → http://<your-pc-ip>:8000
///  In production:     → https://your-app.onrender.com
/// ─────────────────────────────────────────────────────────────
class ApiService {
  static const String _base = 'http://10.0.2.2:8000'; // ← change for real device

  // ── Expense: save new expense ──────────────────────────────
  static Future<void> addExpense(Map<String, dynamic> expense) async {
    final uri = Uri.parse('$_base/expenses');
    final resp = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(expense),
    );
    if (resp.statusCode != 200 && resp.statusCode != 201) {
      throw Exception('Failed to save expense: ${resp.body}');
    }
  }

  // ── ML: get next-month prediction for a user ───────────────
  //
  // The FastAPI endpoint /predict receives the user's live
  // expense history and returns predicted amounts per category.
  //
  // Response shape:
  // {
  //   "income": 52548,
  //   "predicted_expenses": 40300,
  //   "predicted_savings": 12248,
  //   "savings_rate": 23.3,
  //   "categories": {
  //     "Food & Groceries": 7058,
  //     "Rent": 0,
  //     ...
  //   },
  //   "warning": null  // or "overspend" / "low_savings"
  // }
  static Future<Map<String, dynamic>> getPrediction({
    required String userId,
  }) async {
    final uri = Uri.parse('$_base/predict/$userId');
    final resp = await http.get(uri,
        headers: {'Content-Type': 'application/json'});

    if (resp.statusCode == 200) {
      return jsonDecode(resp.body) as Map<String, dynamic>;
    }
    throw Exception('Prediction failed: ${resp.statusCode} ${resp.body}');
  }

  // ── ML: predict with custom live data (inline entry) ───────
  //
  // Called when user wants a real-time prediction based on
  // the expenses they JUST entered this month (not historical).
  static Future<Map<String, dynamic>> predictFromLiveData({
    required Map<String, dynamic> livePayload,
  }) async {
    final uri = Uri.parse('$_base/predict-live');
    final resp = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(livePayload),
    );
    if (resp.statusCode == 200) {
      return jsonDecode(resp.body) as Map<String, dynamic>;
    }
    throw Exception('Live prediction failed: ${resp.body}');
  }

  // ── Get expense history for a user ────────────────────────
  static Future<List<Map<String, dynamic>>> getExpenses({
    required String userId,
  }) async {
    final uri = Uri.parse('$_base/expenses/$userId');
    final resp = await http.get(uri);
    if (resp.statusCode == 200) {
      final list = jsonDecode(resp.body) as List;
      return list.cast<Map<String, dynamic>>();
    }
    throw Exception('Failed to load expenses: ${resp.body}');
  }

  // ── Get AI text insight ───────────────────────────────────
  static Future<String> askAI(String question) async {
    final uri = Uri.parse('$_base/ai/ask');
    final resp = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'question': question}),
    );
    if (resp.statusCode == 200) {
      return (jsonDecode(resp.body) as Map)['answer'] as String;
    }
    throw Exception('AI ask failed: ${resp.body}');
  }
}
