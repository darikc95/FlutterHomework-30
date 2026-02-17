import 'api_client.dart';

class RealApiClient implements ApiClient {
  RealApiClient();

  @override
  Future<String> fetchData() async {
    await Future.delayed(const Duration(milliseconds: 200));
    return 'real data';
  }
}
