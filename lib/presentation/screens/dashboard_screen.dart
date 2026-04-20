import 'package:flutter/material.dart';
import '../../core/logic/engines/renal_engine.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  late TextEditingController _creatinineController;
  late TextEditingController _ageController;
  bool _isFemale = false;
  bool _isBlack = false;
  double? _gfr;
  String? _classification;
  double? _savings;

  @override
  void initState() {
    super.initState();
    _creatinineController = TextEditingController();
    _ageController = TextEditingController();
  }

  @override
  void dispose() {
    _creatinineController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  void _calculateGFR() {
    final creatinine = double.tryParse(_creatinineController.text);
    final age = int.tryParse(_ageController.text);

    if (creatinine == null || age == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, preencha todos os campos')),
      );
      return;
    }

    final gfr = RenalEngine.calculateGFR(creatinine, age, _isFemale, _isBlack);
    final classification = RenalEngine.classifyKidneyFunction(gfr);
    final savings = RenalEngine.calculateSUSSavings(gfr, 30);

    setState(() {
      _gfr = gfr;
      _classification = classification;
      _savings = savings;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fluxsus - Gestor Clínico'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Card de Boas-vindas
            Card(
              color: const Color(0xFF005b9f).withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Icon(
                      Icons.health_and_safety,
                      color: Color(0xFF005b9f),
                      size: 48,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Bem-vindo ao Fluxsus',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF005b9f),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Otimizando recursos do SUS através de decisão clínica apoiada',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Seção de Cálculo de TFG
            const Text(
              'Calculadora CKD-EPI',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // Input de Creatinina
            TextField(
              controller: _creatinineController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: 'Creatinina Sérica (mg/dL)',
                hintText: 'Ex: 1.2',
                prefixIcon: const Icon(Icons.science),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Input de Idade
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Idade (anos)',
                hintText: 'Ex: 45',
                prefixIcon: const Icon(Icons.cake),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Switches para sexo e raça
            Row(
              children: [
                Expanded(
                  child: SwitchListTile(
                    title: const Text('Mulher'),
                    value: _isFemale,
                    onChanged: (value) {
                      setState(() {
                        _isFemale = value;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: SwitchListTile(
                    title: const Text('Raça Negra'),
                    value: _isBlack,
                    onChanged: (value) {
                      setState(() {
                        _isBlack = value;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Botão de Calcular
            ElevatedButton.icon(
              onPressed: _calculateGFR,
              icon: const Icon(Icons.calculate),
              label: const Text('Calcular TFG'),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
            const SizedBox(height: 24),

            // Resultados
            if (_gfr != null) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Resultados',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF005b9f),
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildResultRow(
                        'TFG (mL/min/1.73m²)',
                        '${_gfr!.toStringAsFixed(1)}',
                        Colors.blue,
                      ),
                      const SizedBox(height: 8),
                      _buildResultRow(
                        'Classificação',
                        _classification!,
                        _getClassificationColor(_gfr!),
                      ),
                      const SizedBox(height: 8),
                      _buildResultRow(
                        'Economia Estimada (30 dias)',
                        'R\$ ${_savings!.toStringAsFixed(2)}',
                        Colors.green,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildResultRow(String label, String value, Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 14)),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  Color _getClassificationColor(double gfr) {
    if (gfr >= 90) return Colors.green;
    if (gfr >= 60) return Colors.lightGreen;
    if (gfr >= 45) return Colors.orange;
    if (gfr >= 30) return Colors.deepOrange;
    if (gfr >= 15) return Colors.red;
    return Colors.darkRed;
  }
}
