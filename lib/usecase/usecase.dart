import '../repository/repository.dart';

class UseCase {
  final Repository repository;

  UseCase(this.repository);

  Future<String> execute() async {
    return repository.getData();
  }
}
