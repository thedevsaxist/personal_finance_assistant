// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transaction.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FinancialTransaction _$FinancialTransactionFromJson(
  Map<String, dynamic> json,
) => _FinancialTransaction(
  id: json['id'] as String,
  amount: (json['amount'] as num).toDouble(),
  type: $enumDecode(_$TransactionTypeEnumMap, json['type']),
  category: json['category'] as String,
  note: json['note'] as String?,
  date: DateTime.parse(json['date'] as String),
);

Map<String, dynamic> _$FinancialTransactionToJson(
  _FinancialTransaction instance,
) => <String, dynamic>{
  'id': instance.id,
  'amount': instance.amount,
  'type': _$TransactionTypeEnumMap[instance.type]!,
  'category': instance.category,
  'note': instance.note,
  'date': instance.date.toIso8601String(),
};

const _$TransactionTypeEnumMap = {
  TransactionType.income: 'income',
  TransactionType.expense: 'expense',
};
