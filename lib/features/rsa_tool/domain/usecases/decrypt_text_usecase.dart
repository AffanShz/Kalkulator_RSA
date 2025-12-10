import '../entities/decryption_result.dart';
import '../repositories/rsa_repository.dart';

class DecryptTextUseCase {
  final RsaRepository repository;

  DecryptTextUseCase(this.repository);

  DecryptionResult call(String cipherList, BigInt d, BigInt n) {
    return repository.decryptText(cipherList, d, n);
  }
}
