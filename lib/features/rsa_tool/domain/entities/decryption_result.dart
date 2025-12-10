class DecryptionResult {
  final List<BigInt> originalCipher;
  final String decryptedText;
  final List<String> calculationSteps;

  DecryptionResult({
    required this.originalCipher,
    required this.decryptedText,
    required this.calculationSteps,
  });
}
