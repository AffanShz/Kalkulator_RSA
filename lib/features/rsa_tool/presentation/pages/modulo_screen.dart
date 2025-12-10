import 'package:flutter/material.dart';
import '../../data/repositories/rsa_repository_impl.dart';
import '../../domain/usecases/calculate_power_modulo_usecase.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/result_card.dart';
import '../../../../core/theme/theme.dart';

class ModuloScreen extends StatefulWidget {
  const ModuloScreen({super.key});

  @override
  State<ModuloScreen> createState() => _ModuloScreenState();
}

class _ModuloScreenState extends State<ModuloScreen> {
  final TextEditingController _baseController = TextEditingController();
  final TextEditingController _exponentController = TextEditingController();
  final TextEditingController _modulusController = TextEditingController();
  String _powerResult = "";

  late CalculatePowerModuloUseCase _calculatePowerModuloUseCase;

  @override
  void initState() {
    super.initState();
    final repository = RsaRepositoryImpl();
    _calculatePowerModuloUseCase = CalculatePowerModuloUseCase(repository);
  }

  @override
  void dispose() {
    _baseController.dispose();
    _exponentController.dispose();
    _modulusController.dispose();
    super.dispose();
  }

  void _calculate() {
    try {
      if (_baseController.text.isEmpty ||
          _exponentController.text.isEmpty ||
          _modulusController.text.isEmpty) {
        setState(() => _powerResult = "Mohon isi semua field.");
        return;
      }

      BigInt base = BigInt.parse(_baseController.text);
      BigInt exponent = BigInt.parse(_exponentController.text);
      BigInt modulus = BigInt.parse(_modulusController.text);

      BigInt result = _calculatePowerModuloUseCase(base, exponent, modulus);

      setState(() {
        _powerResult = result.toString();
      });
    } catch (e) {
      setState(() => _powerResult = "Error: Input tidak valid.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kalkulator Modulo")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Hitung Base^Exponent mod Modulus",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            CustomTextField(
              controller: _baseController,
              label: "Base (Message / Cipher)",
            ),
            const SizedBox(height: 15),
            CustomTextField(
              controller: _exponentController,
              label: "Exponent (e / d)",
            ),
            const SizedBox(height: 15),
            CustomTextField(
              controller: _modulusController,
              label: "Modulus (n)",
            ),
            const SizedBox(height: 25),
            CustomButton(
              text: "HITUNG MODULO",
              onPressed: _calculate,
              color: AppColors.hunterGreen,
              icon: Icons.calculate,
            ),
            const SizedBox(height: 30),
            ResultCard(
              title: "Hasil:",
              value: _powerResult,
              backgroundColor: AppColors.dustGrey.withOpacity(0.3),
              textColor: AppColors.hunterGreen,
            ),
          ],
        ),
      ),
    );
  }
}
