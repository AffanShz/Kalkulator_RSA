// import 'package:flutter/foundation.dart';
import '../../domain/entities/encryption_result.dart';
import '../../domain/entities/decryption_result.dart';
import '../../domain/entities/rsa_key.dart';
import '../../domain/repositories/rsa_repository.dart';

class RsaRepositoryImpl implements RsaRepository {
  @override
  BigInt calculatePowerModulo(BigInt base, BigInt exponent, BigInt modulus) {
    return base.modPow(exponent, modulus);
  }

  @override
  List<BigInt> generateSuggestionsForE(BigInt p, BigInt q) {
    // Hitung phi(n)
    BigInt phi = (p - BigInt.one) * (q - BigInt.one);

    List<BigInt> foundEs = [];

    // 1. Cek Standard RSA Primes (Pilihan terbaik)
    List<int> standards = [3, 5, 17, 257, 65537];
    for (var val in standards) {
      BigInt bigVal = BigInt.from(val);
      if (bigVal < phi && bigVal.gcd(phi) == BigInt.one) {
        foundEs.add(bigVal);
      }
    }

    // 2. Cek angka ganjil kecil lainnya jika opsi masih sedikit
    BigInt candidate = BigInt.from(7);
    int count = 0;
    // Loop cari maksimal 5 tambahan
    while (count < 5 && candidate < BigInt.from(100) && candidate < phi) {
      if (!foundEs.contains(candidate) && candidate.gcd(phi) == BigInt.one) {
        foundEs.add(candidate);
        count++;
      }
      candidate += BigInt.two; // Cek angka ganjil saja
    }

    return foundEs;
  }

  @override
  RsaKey calculatePrivateKey(BigInt p, BigInt q, BigInt e) {
    BigInt n = p * q;
    BigInt phi = (p - BigInt.one) * (q - BigInt.one);

    if (e <= BigInt.one || e >= phi) {
      // Return key with values but d as null or handle error properly.
      // For now returning current calculation, but caller might need to validate
      throw Exception("Error: 'e' harus 1 < e < phi");
    }

    if (e.gcd(phi) != BigInt.one) {
      throw Exception(
        "Error: GCD(e, phi) != 1. e tidak valid untuk p dan q ini.",
      );
    }

    BigInt d = e.modInverse(phi);

    return RsaKey(p: p, q: q, n: n, e: e, d: d, phi: phi);
  }

  @override
  EncryptionResult encryptText(String text, BigInt e, BigInt n) {
    List<BigInt> encryptedValues = [];
    List<String> calculationSteps = [];

    for (int i = 0; i < text.length; i++) {
      String char = text[i];
      int charCode = text.codeUnitAt(i);
      BigInt m = BigInt.from(charCode);
      BigInt c = m.modPow(e, n);
      encryptedValues.add(c);

      // Step: m^e mod n = C
      calculationSteps.add("'$char' (ASCII $m) ^ $e mod $n = $c");
    }
    return EncryptionResult(
      originalText: text,
      encryptedValues: encryptedValues,
      calculationSteps: calculationSteps,
    );
  }

  @override
  DecryptionResult decryptText(String cipherList, BigInt d, BigInt n) {
    if (cipherList.trim().isEmpty) {
      return DecryptionResult(
        originalCipher: [],
        decryptedText: "",
        calculationSteps: [],
      );
    }

    List<String> parts = cipherList.split(RegExp(r'[\s,]+'));
    List<BigInt> originalCipher = [];
    StringBuffer decryptedTextBuffer = StringBuffer();
    List<String> calculationSteps = [];

    for (var part in parts) {
      if (part.trim().isEmpty) continue;
      try {
        BigInt c = BigInt.parse(part.trim());
        originalCipher.add(c);

        // m = C^d mod n
        BigInt m = c.modPow(d, n);
        String char = String.fromCharCode(m.toInt());
        decryptedTextBuffer.write(char);

        // Step
        calculationSteps.add("$c ^ $d mod $n = $m ('$char')");
      } catch (e) {
        // Skip or mark invalid inputs
        calculationSteps.add("Input '$part' invalid");
      }
    }

    return DecryptionResult(
      originalCipher: originalCipher,
      decryptedText: decryptedTextBuffer.toString(),
      calculationSteps: calculationSteps,
    );
  }
}
