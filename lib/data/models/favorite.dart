class Favorite {
  final int userId;
  final int menuId;

  Favorite({required this.userId, required this.menuId});

  factory Favorite.fromJson(Map<String, dynamic> json) => Favorite(
        userId: int.parse(json['user_id'].toString()),
        menuId: int.parse(json['menu_id'].toString()),
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'menu_id': menuId,
      };
}
