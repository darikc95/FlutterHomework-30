import 'api_client.dart';

class MockApiClient implements ApiClient {
  MockApiClient();

  @override
  Future<String> fetchData() async {
    return Future.value('mock data');
  }
}
