class Payment {
  final int id;
  final int orderId;
  final String method; // e.g., DANA, QRIS, Cash
  final double amount;
  final String status; // initiated, success, failed
  final String? providerRef;

  Payment({
    required this.id,
    required this.orderId,
    required this.method,
    required this.amount,
    required this.status,
    this.providerRef,
  });

  factory Payment.fromJson(Map<String, dynamic> json) => Payment(
        id: int.parse(json['id'].toString()),
        orderId: int.parse(json['order_id'].toString()),
        method: json['method'],
        amount: double.tryParse(json['amount'].toString()) ?? 0.0,
        status: json['status'] ?? 'initiated',
        providerRef: json['provider_ref'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'order_id': orderId,
        'method': method,
        'amount': amount,
        'status': status,
        'provider_ref': providerRef,
      };
}
