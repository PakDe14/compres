import 'package:cafe_cintanya_disini/core/network/api_client.dart';
import 'package:cafe_cintanya_disini/core/network/endpoints.dart';
import 'package:cafe_cintanya_disini/data/models/category.dart';
import 'package:cafe_cintanya_disini/data/models/menu_item.dart';

abstract class MenuRepository {
  Future<List<Category>> getCategories();
  Future<List<MenuItem>> getMenus({int? categoryId, String? query});
}

class MenuRepositoryImpl implements MenuRepository {
  final ApiClient api;

  MenuRepositoryImpl(this.api);

  @override
  Future<List<Category>> getCategories() async {
    final response = await api.get(Endpoints.categories);
    final List data = response.data['data'] ?? [];
    return data.map((e) => Category.fromJson(e)).toList();
  }

  @override
  Future<List<MenuItem>> getMenus({int? categoryId, String? query}) async {
    final response = await api.get(Endpoints.menus, query: {
      if (categoryId != null) 'category_id': categoryId,
      if (query != null) 'q': query,
    });
    final List data = response.data['data'] ?? [];
    return data.map((e) => MenuItem.fromJson(e)).toList();
  }
}
