import '../entities/rsa_key.dart';
import '../entities/encryption_result.dart';
import '../entities/decryption_result.dart';

abstract class RsaRepository {
  BigInt calculatePowerModulo(BigInt base, BigInt exponent, BigInt modulus);
  List<BigInt> generateSuggestionsForE(BigInt p, BigInt q);
  RsaKey calculatePrivateKey(BigInt p, BigInt q, BigInt e);
  EncryptionResult encryptText(String text, BigInt e, BigInt n);
  DecryptionResult decryptText(String cipherList, BigInt d, BigInt n);
}
