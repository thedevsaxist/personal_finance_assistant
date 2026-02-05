import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:personal_finance_assistant/starter_kit.dart';

import '../../../../core/utils/currency_formatter.dart';
import '../../../../shared/enums/transaction_type_enum.dart';
import '../notifiers/home_screen_notifier.dart';

@RoutePage()
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(homeScreenProvider);
    final notifier = ref.read(homeScreenProvider.notifier);

    final totalBalance = state.balance;

    final totalIncome = state.transactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);

    final totalExpense = state.transactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);

    return Scaffold(
      appBar: AppBar(title: const Text("Overview"), elevation: 0),
      body: RefreshIndicator(
        onRefresh: () => ref.read(homeScreenProvider.notifier).refresh(),
        child: CustomScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: GestureDetector(
                onLongPress: () => _showEditBalanceDialog(context, totalBalance),
                child: _SummaryCard(balance: totalBalance, income: totalIncome, expense: totalExpense),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverToBoxAdapter(
                child: Text("Recent Transactions", style: Theme.of(context).textTheme.titleLarge),
              ),
            ),
            state.transactions.isEmpty
                ? const SliverFillRemaining(hasScrollBody: false, child: Center(child: Text("No transactions yet")))
                : SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final transaction = state.transactions[index];
                      return Dismissible(
                        key: ValueKey(transaction.id),
                        direction: DismissDirection.endToStart,
                        confirmDismiss: (direction) async {
                          return await showDialog(
                            context: context,
                            builder: (context) => AlertDialog(
                              title: const Text("Delete Transaction"),
                              content: Text(
                                "Do you want to delete the ${transaction.type.name} transaction of ${CurrencyFormatter.format(transaction.amount)}?",
                              ),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(false),
                                  child: const Text("Cancel"),
                                ),
                                TextButton(
                                  onPressed: () => Navigator.of(context).pop(true),
                                  style: TextButton.styleFrom(foregroundColor: AppColors.errorMain),
                                  child: const Text("Delete"),
                                ),
                              ],
                            ),
                          );
                        },
                        onDismissed: (_) {
                          notifier.removeTransaction(transaction.id);
                        },
                        background: Container(
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          color: AppColors.errorBackground,
                          child: Icon(Icons.delete, color: AppColors.errorMain),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: transaction.type == TransactionType.income
                                ? AppColors.successBackground
                                : AppColors.errorBackground,
                            child: Icon(
                              transaction.type == TransactionType.income ? Icons.arrow_downward : Icons.arrow_upward,
                              color: transaction.type == TransactionType.income
                                  ? AppColors.successMain
                                  : AppColors.errorMain,
                            ),
                          ),
                          title: Text(transaction.category),
                          subtitle: Text(transaction.note ?? ''),
                          trailing: Text(
                            '${transaction.type == TransactionType.income ? "+" : "-"} ${CurrencyFormatter.format(transaction.amount)}',
                            style: TextStyle(
                              color: transaction.type == TransactionType.income
                                  ? AppColors.successMain
                                  : AppColors.errorMain,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      );
                    }, childCount: state.transactions.length),
                  ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddTransactionSheet(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddTransactionSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => const _AddTransactionSheet(),
    );
  }

  void _showEditBalanceDialog(BuildContext context, double currentBalance) {
    final controller = TextEditingController(text: currentBalance.toStringAsFixed(2));
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        content: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: "New Balance", prefixText: "₦"),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              final newBalance = double.tryParse(controller.text);
              if (newBalance != null) {
                ref.read(homeScreenProvider.notifier).updateBalance(newBalance);
                Navigator.pop(context);
              }
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  final double balance;
  final double income;
  final double expense;

  const _SummaryCard({required this.balance, required this.income, required this.expense});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Theme.of(context).primaryColor.withValues(alpha: 0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text("Total Balance", style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(
            CurrencyFormatter.format(balance),
            style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildStatItem("Income", income, AppColors.successBackground),
              _buildStatItem("Expense", expense, AppColors.errorBackground),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, double amount, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.circle, size: 10, color: color),
            const SizedBox(width: 4),
            Text(label, style: const TextStyle(color: Colors.white70)),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          CurrencyFormatter.format(amount),
          style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _AddTransactionSheet extends ConsumerStatefulWidget {
  const _AddTransactionSheet();

  @override
  ConsumerState<_AddTransactionSheet> createState() => _AddTransactionSheetState();
}

class _AddTransactionSheetState extends ConsumerState<_AddTransactionSheet> {
  final _amountController = TextEditingController();
  final _noteController = TextEditingController();
  TransactionType _type = TransactionType.expense;
  String _category = 'Food';

  final List<String> _categories = [
    'Food',
    'Transport',
    'Shopping',
    'Bills',
    'Entertainment',
    'Health',
    'Salary',
    'Other',
  ];

  @override
  void dispose() {
    _amountController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, right: 16, top: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Add Transaction", style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: ChoiceChip(
                  label: const Text('Expense'),
                  selected: _type == TransactionType.expense,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _type = TransactionType.expense);
                    }
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ChoiceChip(
                  label: const Text('Income'),
                  selected: _type == TransactionType.income,
                  onSelected: (selected) {
                    if (selected) {
                      setState(() => _type = TransactionType.income);
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _amountController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: const InputDecoration(
              labelText: "Amount",
              prefixText: "₦",
              hintText: "5,000",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            initialValue: _category,
            decoration: const InputDecoration(labelText: "Category", border: OutlineInputBorder()),
            items: _categories.map((c) {
              return DropdownMenuItem(value: c, child: Text(c));
            }).toList(),
            onChanged: (val) => setState(() => _category = val!),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _noteController,
            decoration: const InputDecoration(labelText: "Note (Optional)", border: OutlineInputBorder()),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () {
              final amount = double.tryParse(_amountController.text);
              if (amount == null) return;

              ref
                  .read(homeScreenProvider.notifier)
                  .addTransaction(amount: amount, type: _type, category: _category, note: _noteController.text);
              Navigator.pop(context);
            },
            child: const Text("Save Transaction"),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
