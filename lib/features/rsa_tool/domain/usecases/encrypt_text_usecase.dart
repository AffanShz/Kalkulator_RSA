import '../entities/encryption_result.dart';
import '../repositories/rsa_repository.dart';

class EncryptTextUseCase {
  final RsaRepository repository;

  EncryptTextUseCase(this.repository);

  EncryptionResult call(String text, BigInt e, BigInt n) {
    return repository.encryptText(text, e, n);
  }
}
