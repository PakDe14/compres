class Activity {
  final int id;
  final int userId;
  final String type; // booking, order, payment
  final int refId;
  final String title;
  final String message;
  final DateTime createdAt;

  Activity({
    required this.id,
    required this.userId,
    required this.type,
    required this.refId,
    required this.title,
    required this.message,
    required this.createdAt,
  });

  factory Activity.fromJson(Map<String, dynamic> json) => Activity(
        id: int.parse(json['id'].toString()),
        userId: int.parse(json['user_id'].toString()),
        type: json['type'],
        refId: int.parse(json['ref_id'].toString()),
        title: json['title'] ?? '',
        message: json['message'] ?? '',
        createdAt: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'type': type,
        'ref_id': refId,
        'title': title,
        'message': message,
        'created_at': createdAt.toIso8601String(),
      };
}
