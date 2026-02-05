import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:personal_finance_assistant/src/core/storage/balance_storage.dart';

import '../../../../shared/enums/transaction_type_enum.dart';
import '../../domain/entities/transaction.dart';

part 'home_screen_notifier.freezed.dart';
part 'home_screen_notifier.g.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({@Default([]) List<FinancialTransaction> transactions}) = _HomeState;
}

@riverpod
class HomeScreenNotifier extends _$HomeScreenNotifier {
  @override
  HomeState build() {
    final transactions = BalanceStorage.getTransactions();
    return HomeState(transactions: transactions);
  }

  void addTransaction({required double amount, required TransactionType type, required String category, String? note}) {
    final transaction = FinancialTransaction(
      id: DateTime.now().toIso8601String(),
      amount: amount,
      type: type,
      category: category,
      note: note,
      date: DateTime.now(),
    );
    final newTransactions = [transaction, ...state.transactions];
    state = state.copyWith(transactions: newTransactions);
    BalanceStorage.saveTransactions(newTransactions);
  }

  void removeTransaction(String id) {
    final newTransactions = state.transactions.where((t) => t.id != id).toList();
    state = state.copyWith(transactions: newTransactions);
    BalanceStorage.saveTransactions(newTransactions);
  }
}
