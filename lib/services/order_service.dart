import 'api_client.dart';

class OrderService {
  OrderService._();
  static final OrderService instance = OrderService._();

  final _client = ApiClient.instance;

  Future<Map<String, dynamic>> placeOrder({
    required List<Map<String, dynamic>> items,
    required String addressId,
  }) =>
      _client.post('/orders', body: {
        'items': items,
        'address_id': addressId,
      });

  Future<Map<String, dynamic>> getOrders() => _client.get('/orders');

  Future<Map<String, dynamic>> getOrder(String orderId) =>
      _client.get('/orders/$orderId');

  Future<Map<String, dynamic>> trackOrder(String orderId) =>
      _client.get('/orders/$orderId/track');

  Future<Map<String, dynamic>> getAddresses() => _client.get('/addresses');

  Future<Map<String, dynamic>> addAddress(Map<String, dynamic> address) =>
      _client.post('/addresses', body: address);

  Future<Map<String, dynamic>> deleteAddress(String addressId) =>
      _client.delete('/addresses/$addressId');

  Future<Map<String, dynamic>> subscribe({
    required String cycle,
    required List<String> days,
    required List<Map<String, dynamic>> items,
    required String addressId,
  }) =>
      _client.post('/subscriptions', body: {
        'billing_cycle': cycle,
        'delivery_days': days,
        'items': items,
        'address_id': addressId,
      });
}
