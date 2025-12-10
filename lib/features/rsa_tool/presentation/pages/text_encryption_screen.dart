import 'package:flutter/material.dart';
import '../../data/repositories/rsa_repository_impl.dart';
import '../../domain/usecases/encrypt_text_usecase.dart';
import '../../domain/usecases/decrypt_text_usecase.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/result_card.dart';
import '../../../../core/theme/theme.dart';

class TextEncryptionScreen extends StatefulWidget {
  const TextEncryptionScreen({super.key});

  @override
  State<TextEncryptionScreen> createState() => _TextEncryptionScreenState();
}

class _TextEncryptionScreenState extends State<TextEncryptionScreen> {
  bool _isEncryptMode = true; // true = Encrypt, false = Decrypt

  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _eController = TextEditingController();
  final TextEditingController _dController =
      TextEditingController(); // Private key for decrypt
  final TextEditingController _nController = TextEditingController();

  String _resultText = "";
  List<String> _calculationSteps = [];

  late EncryptTextUseCase _encryptTextUseCase;
  late DecryptTextUseCase _decryptTextUseCase;

  @override
  void initState() {
    super.initState();
    final repository = RsaRepositoryImpl();
    _encryptTextUseCase = EncryptTextUseCase(repository);
    _decryptTextUseCase = DecryptTextUseCase(repository);
  }

  @override
  void dispose() {
    _inputController.dispose();
    _eController.dispose();
    _dController.dispose();
    _nController.dispose();
    super.dispose();
  }

  void _process() {
    setState(() {
      _resultText = "";
      _calculationSteps = [];
    });

    try {
      if (_nController.text.isEmpty) {
        setState(() => _resultText = "Mohon isi Modulus (n).");
        return;
      }
      BigInt nVal = BigInt.parse(_nController.text);

      if (_isEncryptMode) {
        // ENCRYPTION
        if (_inputController.text.isEmpty || _eController.text.isEmpty) {
          setState(() => _resultText = "Mohon isi Pesan dan Public Key (e).");
          return;
        }
        BigInt eVal = BigInt.parse(_eController.text);
        final result = _encryptTextUseCase(_inputController.text, eVal, nVal);
        setState(() {
          _resultText = result.formattedResult;
          _calculationSteps = result.calculationSteps;
        });
      } else {
        // DECRYPTION
        if (_inputController.text.isEmpty || _dController.text.isEmpty) {
          setState(
            () => _resultText = "Mohon isi Ciphertext dan Private Key (d).",
          );
          return;
        }
        BigInt dVal = BigInt.parse(_dController.text);
        final result = _decryptTextUseCase(_inputController.text, dVal, nVal);
        setState(() {
          _resultText = result.decryptedText;
          _calculationSteps = result.calculationSteps;
        });
      }
    } catch (e) {
      setState(() => _resultText = "Error: Input tidak valid. ${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Enkripsi & Dekripsi Teks")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Mode Selection Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<bool>(
                  value: _isEncryptMode,
                  isExpanded: true,
                  items: const [
                    DropdownMenuItem(
                      value: true,
                      child: Text("Mode: Enkripsi (Text -> Cipher)"),
                    ),
                    DropdownMenuItem(
                      value: false,
                      child: Text("Mode: Dekripsi (Cipher -> Text)"),
                    ),
                  ],
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        _isEncryptMode = val;
                        _resultText = "";
                        _calculationSteps = [];
                        _inputController.clear();
                        // Optional: Clear other fields or keep them
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            CustomTextField(
              controller: _inputController,
              label: _isEncryptMode
                  ? "Pesan Teks (Plaintext)"
                  : "Ciphertext (pisahkan koma)",
              numericOnly:
                  !_isEncryptMode, // Cipher input expects numbers/commas
            ),
            const SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: CustomTextField(
                    controller: _isEncryptMode ? _eController : _dController,
                    label: _isEncryptMode
                        ? "Public Key (e)"
                        : "Private Key (d)",
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomTextField(
                    controller: _nController,
                    label: "Modulus (n)",
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),

            CustomButton(
              text: _isEncryptMode ? "ENKRIPSI PESAN" : "DEKRIPSI PESAN",
              onPressed: _process,
              color: _isEncryptMode
                  ? AppColors.pineTeal
                  : AppColors.hunterGreen,
              icon: _isEncryptMode ? Icons.lock : Icons.lock_open,
            ),
            const SizedBox(height: 30),

            ResultCard(
              title: _isEncryptMode
                  ? "Hasil Enkripsi (Ciphertext ASCII):"
                  : "Hasil Dekripsi (Plaintext):",
              value: _resultText,
              backgroundColor: AppColors.dustGrey.withOpacity(0.3),
              textColor: _isEncryptMode
                  ? AppColors.pineTeal
                  : AppColors.hunterGreen,
            ),

            if (_calculationSteps.isNotEmpty) ...[
              const SizedBox(height: 20),
              const Text(
                "Proses Perhitungan:",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                height: 200, // Fixed height with scroll
                child: ListView.builder(
                  itemCount: _calculationSteps.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        "${index + 1}. ${_calculationSteps[index]}",
                        style: const TextStyle(
                          fontFamily: 'Courier',
                          fontSize: 14,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
