import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import '../../data/repositories/transaction_repository_impl.dart';

import '../../../../shared/enums/transaction_type_enum.dart';
import '../../domain/entities/transaction.dart';

part 'home_screen_notifier.freezed.dart';
part 'home_screen_notifier.g.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({@Default([]) List<FinancialTransaction> transactions, @Default(0.0) double balance}) =
      _HomeState;
}

@riverpod
class HomeScreenNotifier extends _$HomeScreenNotifier {
  @override
  HomeState build() {
    final repo = ref.watch(transactionRepositoryImplProvider);

    // Load initial data from local storage (repository handles this)
    // We can't use await here because build is sync.
    // However, the repository methods we are calling are async.
    // We might want to use AsyncNotifier, but that would change the UI.
    // For now, let's keep it sync and fetch initial data from BalanceStorage directly
    // or through sync calls if possible.
    // But BalanceStorage IS sync in its get methods!

    final transactions = repo
        .getTransactionsSync(); // I should add these sync methods or just use BalanceStorage for initial.
    final balance = repo.getBalanceSync();

    // Trigger background sync
    Future.microtask(() => _syncWithRemote());

    return HomeState(transactions: transactions, balance: balance);
  }

  Future<void> refresh() async {
    await _syncWithRemote();
  }

  Future<void> _syncWithRemote() async {
    await ref.read(transactionRepositoryImplProvider).syncData();
    // After sync, update state if needed
    final repo = ref.read(transactionRepositoryImplProvider);
    state = state.copyWith(transactions: await repo.getTransactions(), balance: await repo.getBalance());
  }

  Future<void> addTransaction({
    required double amount,
    required TransactionType type,
    required String category,
    String? note,
  }) async {
    final transaction = FinancialTransaction(
      id: DateTime.now().toIso8601String(),
      amount: amount,
      type: type,
      category: category,
      note: note,
      date: DateTime.now(),
    );

    final newTransactions = [transaction, ...state.transactions];
    final newBalance = type == TransactionType.income ? state.balance + amount : state.balance - amount;

    state = state.copyWith(transactions: newTransactions, balance: newBalance);

    final repo = ref.read(transactionRepositoryImplProvider);
    await repo.saveTransaction(transaction);
    await repo.updateBalance(newBalance);
  }

  Future<void> removeTransaction(String id) async {
    final newTransactions = state.transactions.where((t) => t.id != id).toList();

    state = state.copyWith(transactions: newTransactions);

    final repo = ref.read(transactionRepositoryImplProvider);
    await repo.deleteTransaction(id);
  }

  Future<void> updateBalance(double newBalance) async {
    state = state.copyWith(balance: newBalance);
    final repo = ref.read(transactionRepositoryImplProvider);
    await repo.updateBalance(newBalance);
  }
}
