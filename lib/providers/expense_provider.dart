import 'package:flutter/foundation.dart';
import '../models/expense.dart';
import '../db/db_helper.dart';

class ExpenseProvider with ChangeNotifier {
  final DBHelper _db = DBHelper();
  List<Expense> _expenses = [];
  double _total = 0.0;

  List<Expense> get expenses => _expenses;
  double get total => _total;

  // Muat data dari DB
  Future<void> loadExpenses() async {
    try {
      _expenses = await _db.getExpenses();
      _total = _expenses.fold(0.0, (sum, item) => sum + item.amount);
      notifyListeners();
    } catch (e) {
      debugPrint('Error load expenses: $e');
    }
  }

  // Tambah pengeluaran
  Future<void> addExpense(String title, double amount) async {
    if (title.trim().isEmpty || amount <= 0) {
      throw Exception('Judul tidak boleh kosong dan jumlah harus > 0');
    }
    try {
      final newExpense = Expense(
        title: title.trim(),
        amount: amount,
        date: DateTime.now().toIso8601String().split('T')[0], // yyyy-MM-dd
      );
      await _db.insertExpense(newExpense);
      loadExpenses(); // auto-refresh
    } catch (e) {
      rethrow;
    }
  }

  // Hapus pengeluaran
  Future<void> deleteExpense(int id) async {
    try {
      await _db.deleteExpense(id);
      loadExpenses();
    } catch (e) {
      rethrow;
    }
  }

  // Update pengeluaran
  Future<void> updateExpense(int id, String title, double amount) async {
    if (title.trim().isEmpty || amount <= 0) {
      throw Exception('Judul tidak boleh kosong dan jumlah harus > 0');
    }
    try {
      await _db.updateExpense(id, title.trim(), amount);
      await loadExpenses();
    } catch (e) {
      rethrow;
    }
  }
}