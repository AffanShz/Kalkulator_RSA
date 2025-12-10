import '../repositories/rsa_repository.dart';

class GenerateSuggestionsForEUseCase {
  final RsaRepository repository;

  GenerateSuggestionsForEUseCase(this.repository);

  List<BigInt> call(BigInt p, BigInt q) {
    return repository.generateSuggestionsForE(p, q);
  }
}
