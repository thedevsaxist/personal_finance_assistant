import '../../domain/entities/transaction.dart';

abstract class TransactionRepository {
  Future<void> saveTransaction(FinancialTransaction transaction);
  Future<void> saveTransactions(List<FinancialTransaction> transactions);
  Future<List<FinancialTransaction>> getTransactions();
  List<FinancialTransaction> getTransactionsSync();
  Future<void> deleteTransaction(String id);
  Future<void> syncData();
  Future<double> getBalance();
  double getBalanceSync();
  Future<void> updateBalance(double balance);
}
