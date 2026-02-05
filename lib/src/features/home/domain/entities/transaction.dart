import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../../shared/enums/transaction_type_enum.dart';

part 'transaction.freezed.dart';
part 'transaction.g.dart';

@freezed
abstract class FinancialTransaction with _$FinancialTransaction {
  const factory FinancialTransaction({
    required String id,
    required double amount,
    required TransactionType type,
    required String category,
    String? note,
    required DateTime date,
  }) = _FinancialTransaction;

  factory FinancialTransaction.fromJson(Map<String, dynamic> json) => _$FinancialTransactionFromJson(json);
}
