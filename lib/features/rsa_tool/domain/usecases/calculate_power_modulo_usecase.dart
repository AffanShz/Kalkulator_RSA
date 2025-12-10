import '../repositories/rsa_repository.dart';

class CalculatePowerModuloUseCase {
  final RsaRepository repository;

  CalculatePowerModuloUseCase(this.repository);

  BigInt call(BigInt base, BigInt exponent, BigInt modulus) {
    return repository.calculatePowerModulo(base, exponent, modulus);
  }
}
