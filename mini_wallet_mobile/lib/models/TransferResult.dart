class TransferResult {
  final String transferId;
  final String status;
  final int amount;
  final int fee;
  final int totalDebited;
  final String reason;
  final int totalFeesCollected;

  const TransferResult({
    required this.transferId,
    required this.status,
    required this.amount,
    required this.fee,
    required this.totalDebited,
    required this.reason,
    required this.totalFeesCollected
  });

  factory TransferResult.fromJson(Map<String, dynamic> json) {
    return TransferResult(
      transferId: json['transferId'] as String, 
      status: json['status'] as String, 
      amount: json['amount'] as int, 
      fee: json['fee'] as int, 
      totalDebited: json['totalDebited'] as int, 
      reason: json['reason'] as String, 
      totalFeesCollected: json['totalFeesCollected'] as int
    );
  }
}