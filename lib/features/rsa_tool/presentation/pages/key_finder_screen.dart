import 'package:flutter/material.dart';
import '../../data/repositories/rsa_repository_impl.dart';
import '../../domain/usecases/calculate_private_key_usecase.dart';
import '../../domain/usecases/generate_suggestions_for_e_usecase.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/result_card.dart';
import '../../../../core/theme/theme.dart';

class KeyFinderScreen extends StatefulWidget {
  const KeyFinderScreen({super.key});

  @override
  State<KeyFinderScreen> createState() => _KeyFinderScreenState();
}

class _KeyFinderScreenState extends State<KeyFinderScreen> {
  final TextEditingController _pController = TextEditingController();
  final TextEditingController _qController = TextEditingController();
  final TextEditingController _eController = TextEditingController();

  String _keyResult = "";
  String _nResult = "";
  String _phiResult = "";
  List<BigInt> _suggestedEs = [];

  late GenerateSuggestionsForEUseCase _generateSuggestionsForEUseCase;
  late CalculatePrivateKeyUseCase _calculatePrivateKeyUseCase;

  @override
  void initState() {
    super.initState();
    final repository = RsaRepositoryImpl();
    _generateSuggestionsForEUseCase = GenerateSuggestionsForEUseCase(
      repository,
    );
    _calculatePrivateKeyUseCase = CalculatePrivateKeyUseCase(repository);
  }

  @override
  void dispose() {
    _pController.dispose();
    _qController.dispose();
    _eController.dispose();
    super.dispose();
  }

  void _generateOptions() {
    try {
      if (_pController.text.isEmpty || _qController.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Isi p dan q terlebih dahulu!")),
        );
        return;
      }

      BigInt p = BigInt.parse(_pController.text);
      BigInt q = BigInt.parse(_qController.text);

      List<BigInt> suggestions = _generateSuggestionsForEUseCase(p, q);

      setState(() {
        _suggestedEs = suggestions;
        _keyResult = "";
        _nResult = "";
        _phiResult = "";
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error: Pastikan p dan q angka valid.")),
      );
    }
  }

  void _calculateKeys() {
    try {
      if (_pController.text.isEmpty ||
          _qController.text.isEmpty ||
          _eController.text.isEmpty) {
        setState(() => _keyResult = "Mohon isi p, q, dan e.");
        return;
      }

      BigInt p = BigInt.parse(_pController.text);
      BigInt q = BigInt.parse(_qController.text);
      BigInt eVal = BigInt.parse(_eController.text);

      final result = _calculatePrivateKeyUseCase(p, q, eVal);

      setState(() {
        _nResult = result.n.toString();
        _phiResult = result.phi.toString();
        _keyResult = result.d.toString();
      });
    } catch (e) {
      setState(() => _keyResult = e.toString().replaceAll("Exception: ", ""));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("RSA Key Generator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              "Cari d (Private Key) dari p, q, dan e",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _pController,
                    label: "Prime p",
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomTextField(
                    controller: _qController,
                    label: "Prime q",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                onPressed: _generateOptions,
                icon: const Icon(Icons.lightbulb_outline, size: 18),
                label: const Text("Tampilkan Rekomendasi 'e'"),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.hunterGreen,
                ),
              ),
            ),
            if (_suggestedEs.isNotEmpty) ...[
              const Text(
                "Klik angka di bawah untuk mengisi 'e':",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
              const SizedBox(height: 5),
              Wrap(
                spacing: 8.0,
                children: _suggestedEs.map((val) {
                  return ActionChip(
                    label: Text(val.toString()),
                    backgroundColor: AppColors.drySage.withOpacity(0.3),
                    onPressed: () {
                      _eController.text = val.toString();
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
            ],
            const SizedBox(height: 5),
            CustomTextField(
              controller: _eController,
              label: "Public Exponent (e)",
            ),
            const SizedBox(height: 25),
            CustomButton(
              text: "HITUNG KUNCI (d)",
              onPressed: _calculateKeys,
              color: AppColors.fern,
              icon: Icons.vpn_key,
            ),
            const SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: ResultCard(title: "Modulus (n):", value: _nResult),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ResultCard(title: "Totient (φ):", value: _phiResult),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ResultCard(
              title: "Private Key (d):",
              value: _keyResult,
              backgroundColor: AppColors.drySage.withOpacity(0.2),
              textColor: AppColors.hunterGreen,
            ),
          ],
        ),
      ),
    );
  }
}
