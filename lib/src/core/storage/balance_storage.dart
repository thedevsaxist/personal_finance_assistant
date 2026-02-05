import 'dart:convert';
import 'package:hive_ce_flutter/hive_flutter.dart';

import '../../features/home/domain/entities/transaction.dart';

class BalanceStorage {
  static const String _boxName = 'balance_box';
  static const String _balanceKey = 'user_balance';
  static const String _transactionsKey = 'user_transactions';

  static late Box _box;

  static Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(_boxName);
  }

  static Future<void> saveBalance(double balance) async {
    await _box.put(_balanceKey, balance);
  }

  static double getBalance() {
    return _box.get(_balanceKey, defaultValue: 0.0);
  }

  static Future<void> saveTransactions(List<FinancialTransaction> transactions) async {
    final List<String> jsonList = transactions.map((t) => jsonEncode(t.toJson())).toList();
    await _box.put(_transactionsKey, jsonList);
  }

  static List<FinancialTransaction> getTransactions() {
    final List<dynamic>? jsonList = _box.get(_transactionsKey);
    if (jsonList == null) return [];

    return jsonList.cast<String>().map((jsonStr) => FinancialTransaction.fromJson(jsonDecode(jsonStr))).toList();
  }

  static Future<void> clear() async {
    await _box.clear();
  }
}
