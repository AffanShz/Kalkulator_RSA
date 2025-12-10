class EncryptionResult {
  final String originalText;
  final List<BigInt> encryptedValues;
  final List<String> calculationSteps;

  EncryptionResult({
    required this.originalText,
    required this.encryptedValues,
    required this.calculationSteps,
  });

  String get formattedResult => encryptedValues.join(', ');
}
