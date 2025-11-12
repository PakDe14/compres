import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/category.dart';
import 'package:cafe_cintanya_disini/data/models/menu_item.dart';

class MenuRemoteDataSource {
  final ApiClient api;

  MenuRemoteDataSource(this.api);

  Future<List<Category>> getCategories() async {
    final response = await api.get(Endpoints.categories);
    final List list = response.data['data'] ?? [];
    return list.map((e) => Category.fromJson(e)).toList();
  }

  Future<List<MenuItem>> getMenus({int? categoryId, String? query}) async {
    final response = await api.get(
      Endpoints.menus,
      query: {
        if (categoryId != null) 'category_id': categoryId,
        if (query != null) 'q': query,
      },
    );
    final List list = response.data['data'] ?? [];
    return list.map((e) => MenuItem.fromJson(e)).toList();
  }

  Future<void> toggleFavorite(int menuId) async {
    await api.post('${Endpoints.favorites}/$menuId');
  }

  Future<List<MenuItem>> getFavorites() async {
    final response = await api.get(Endpoints.favorites);
    final List list = response.data['data'] ?? [];
    return list.map((e) => MenuItem.fromJson(e)).toList();
  }
}
