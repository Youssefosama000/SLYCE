import 'api_client.dart';

class MenuService {
  MenuService._();
  static final MenuService instance = MenuService._();

  final _client = ApiClient.instance;

  Future<Map<String, dynamic>> getRestaurants() =>
      _client.get('/restaurants');

  Future<Map<String, dynamic>> getRestaurant(String restaurantId) =>
      _client.get('/restaurants/$restaurantId');

  Future<Map<String, dynamic>> getMenu(String restaurantId) =>
      _client.get('/restaurants/$restaurantId/menu');

  Future<Map<String, dynamic>> getMenuItem(
    String restaurantId,
    String itemId,
  ) =>
      _client.get('/restaurants/$restaurantId/menu/$itemId');

  Future<Map<String, dynamic>> searchItems(String query) =>
      _client.get('/menu/search', query: {'q': query});
}
