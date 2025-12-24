import '../repositories/auth_repository_interface.dart';

class LogoutUseCase {
  final AuthRepositoryInterface repository;

  LogoutUseCase(this.repository);

  Future<void> call() {
    return repository.logout();
  }
}
