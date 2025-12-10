import '../entities/rsa_key.dart';
import '../repositories/rsa_repository.dart';

class CalculatePrivateKeyUseCase {
  final RsaRepository repository;

  CalculatePrivateKeyUseCase(this.repository);

  RsaKey call(BigInt p, BigInt q, BigInt e) {
    return repository.calculatePrivateKey(p, q, e);
  }
}
