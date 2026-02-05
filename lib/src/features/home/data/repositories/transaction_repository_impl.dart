import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../../core/core.dart';
import '../../../../core/network/supabase_provider.dart';
import '../../../../core/storage/balance_storage.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repo/transaction_repository.dart';

part 'transaction_repository_impl.g.dart';

@riverpod
class TransactionRepositoryImpl extends _$TransactionRepositoryImpl
    with RequestHandler
    implements TransactionRepository {
  // @override
  // Ref get ref => ref;

  late final SupabaseClient _supabaseClient;

  @override
  TransactionRepositoryImpl build() {
    _supabaseClient = ref.watch(supabaseClientProvider);
    return this;
  }

  @override
  Future<void> saveTransaction(FinancialTransaction transaction) async {
    // Save locally
    final transactions = getTransactionsSync();
    final newTransactions = [transaction, ...transactions.where((t) => t.id != transaction.id)];
    await BalanceStorage.saveTransactions(newTransactions);

    // Save to Supabase if authenticated
    final user = _supabaseClient.auth.currentUser;
    if (user != null) {
      await handleRequest(() async {
        await _supabaseClient.from('transactions').upsert({
          'id': transaction.id,
          'user_id': user.id,
          'amount': transaction.amount,
          'type': transaction.type.name,
          'category': transaction.category,
          'note': transaction.note,
          'date': transaction.date.toIso8601String(),
        });
        return const ApiResults.success(null);
      }, isLoading: false);
    }
  }

  @override
  Future<void> saveTransactions(List<FinancialTransaction> transactions) async {
    await BalanceStorage.saveTransactions(transactions);

    final user = _supabaseClient.auth.currentUser;
    if (user != null) {
      await handleRequest(() async {
        final data = transactions
            .map(
              (t) => {
                'id': t.id,
                'user_id': user.id,
                'amount': t.amount,
                'type': t.type.name,
                'category': t.category,
                'note': t.note,
                'date': t.date.toIso8601String(),
              },
            )
            .toList();

        await _supabaseClient.from('transactions').upsert(data);
        return const ApiResults.success(null);
      }, isLoading: false);
    }
  }

  @override
  Future<List<FinancialTransaction>> getTransactions() async {
    return BalanceStorage.getTransactions();
  }

  @override
  List<FinancialTransaction> getTransactionsSync() {
    return BalanceStorage.getTransactions();
  }

  @override
  Future<void> deleteTransaction(String id) async {
    final transactions = getTransactionsSync();
    final newTransactions = transactions.where((t) => t.id != id).toList();
    await BalanceStorage.saveTransactions(newTransactions);

    final user = _supabaseClient.auth.currentUser;
    if (user != null) {
      await handleRequest(() async {
        await _supabaseClient.from('transactions').delete().eq('id', id);
        return const ApiResults.success(null);
      }, isLoading: false);
    }
  }

  @override
  Future<void> syncData() async {
    final user = _supabaseClient.auth.currentUser;
    if (user == null) return;

    await handleRequest(() async {
      // 1. Push local transactions to remote (upsert handles duplicates)
      final localTransactions = getTransactionsSync();
      if (localTransactions.isNotEmpty) {
        final data = localTransactions
            .map(
              (t) => {
                'id': t.id,
                'user_id': user.id,
                'amount': t.amount,
                'type': t.type.name,
                'category': t.category,
                'note': t.note,
                'date': t.date.toIso8601String(),
              },
            )
            .toList();
        await _supabaseClient.from('transactions').upsert(data);
      }

      // 2. Fetch all remote transactions
      final List<dynamic> remoteData = await _supabaseClient
          .from('transactions')
          .select()
          .eq('user_id', user.id)
          .order('date', ascending: false);

      final remoteTransactions = remoteData.map((json) => FinancialTransaction.fromJson(json)).toList();

      // 3. Update local storage with remote set
      await BalanceStorage.saveTransactions(remoteTransactions);

      // 4. Fetch/Update remote balance
      final profileData = await _supabaseClient.from('profiles').select('balance').eq('id', user.id).maybeSingle();

      if (profileData != null) {
        final balance = (profileData['balance'] as num).toDouble();
        await BalanceStorage.saveBalance(balance);
      } else {
        // If no remote profile, push local balance
        final localBalance = getBalanceSync();
        await updateBalance(localBalance);
      }

      return const ApiResults.success(null);
    });
  }

  @override
  Future<double> getBalance() async {
    return BalanceStorage.getBalance();
  }

  @override
  double getBalanceSync() {
    return BalanceStorage.getBalance();
  }

  @override
  Future<void> updateBalance(double balance) async {
    await BalanceStorage.saveBalance(balance);

    final user = _supabaseClient.auth.currentUser;
    if (user != null) {
      await handleRequest(() async {
        await _supabaseClient.from('profiles').upsert({
          'id': user.id,
          'balance': balance,
          'updated_at': DateTime.now().toIso8601String(),
        });
        return const ApiResults.success(null);
      }, isLoading: false);
    }
  }
}
