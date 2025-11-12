class Booking {
  final int id;
  final int userId;
  final int tableId;
  final String dateTime;
  final int guests;
  final String? note;
  final String status; // pending, confirmed, cancelled

  Booking({
    required this.id,
    required this.userId,
    required this.tableId,
    required this.dateTime,
    required this.guests,
    this.note,
    required this.status,
  });

  factory Booking.fromJson(Map<String, dynamic> json) => Booking(
        id: int.parse(json['id'].toString()),
        userId: int.parse(json['user_id'].toString()),
        tableId: int.parse(json['table_id'].toString()),
        dateTime: json['reserved_at'],
        guests: int.tryParse(json['guests'].toString()) ?? 1,
        note: json['note'],
        status: json['status'] ?? 'pending',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'table_id': tableId,
        'reserved_at': dateTime,
        'guests': guests,
        'note': note,
        'status': status,
      };
}
