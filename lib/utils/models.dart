class TransactionModel {
  final String id;
  final String type;
  final String currency;
  final String amount;
  final String? accountName;
  final int? fee;
  final String? network;
  final String userId;
  final String transactionId;
  final String reference;
  final String status;
  final String createdAt;
  final String updatedAt;

  TransactionModel({
    required this.id,
    required this.type,
    required this.currency,
    required this.amount,
    this.accountName,
    this.fee,
    this.network,
    required this.userId,
    required this.transactionId,
    required this.reference,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory TransactionModel.fromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'],
      type: json['type'],
      currency: json['currency'],
      amount: json['amount'],
      accountName: json['accountName'],
      fee: json['fee'],
      network: json['network'],
      userId: json['userId'],
      transactionId: json['transactionId'],
      reference: json['reference'],
      status: json['status'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
    );
  }
}
