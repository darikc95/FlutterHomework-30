import '../services/api_client.dart';

class Repository {
  final ApiClient apiClient;

  Repository(this.apiClient);

  Future<String> getData() async {
    return apiClient.fetchData();
  }
}
