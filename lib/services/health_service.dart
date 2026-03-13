import 'api_client.dart';

class HealthService {
  HealthService._();
  static final HealthService instance = HealthService._();

  final _client = ApiClient.instance;

  Future<Map<String, dynamic>> getWeightHistory() =>
      _client.get('/health/weight');

  Future<Map<String, dynamic>> logWeight({
    required double weight,
    required String unit,
  }) =>
      _client.post('/health/weight', body: {
        'weight': weight,
        'unit': unit,
      });
}
