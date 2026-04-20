import 'package:flutter/material.dart';
import '../../core/logic/engines/renal_engine.dart';
import '../../core/logic/engines/wells_engine.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  // Controllers para TFG
  late TextEditingController _creatinineController;
  late TextEditingController _ageController;
  bool _isFemale = false;
  bool _isBlack = false;
  double? _gfr;
  String? _classification;
  double? _savings;

  // Controllers para Wells
  bool _wellsClinicalSignsTVP = false;
  bool _wellsHeartRateOver100 = false;
  bool _wellsRespiratoryRateOver30 = false;
  bool _wellsTemperatureUnder36 = false;
  bool _wellsHemoptysis = false;
  bool _wellsClinicalSignsDVT = false;
  bool _wellsPreviousDiseaseVeinOrPE = false;
  bool _wellsMalignancy = false;
  double? _wellsScore;
  Map<String, dynamic>? _wellsClassification;

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _creatinineController = TextEditingController();
    _ageController = TextEditingController();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _creatinineController.dispose();
    _ageController.dispose();
    _tabController.dispose();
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

  void _calculateWells() {
    final wellsScore = WellsEngine.calculateWellsScore(
      clinicalSignsTVP: _wellsClinicalSignsTVP,
      heartRateOver100: _wellsHeartRateOver100,
      respiratoryRateOver30: _wellsRespiratoryRateOver30,
      temperatureUnder36: _wellsTemperatureUnder36,
      hemoptysis: _wellsHemoptysis,
      clinicalSignsDeepVeinThrombosis: _wellsClinicalSignsDVT,
      previousDiseaseVeinOrPE: _wellsPreviousDiseaseVeinOrPE,
      malignancy: _wellsMalignancy,
    );

    final classification = WellsEngine.classifyPEProbability(wellsScore);

    setState(() {
      _wellsScore = wellsScore;
      _wellsClassification = classification;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fluxsus - Gestor Clínico'),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.favorite), text: 'TFG (CKD-EPI)'),
            Tab(icon: Icon(Icons.warning), text: 'TEP (Wells)'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildRenalEngineTab(),
          _buildWellsEngineTab(),
        ],
      ),
    );
  }

  Widget _buildRenalEngineTab() {
    return SingleChildScrollView(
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
                    'Calculadora de Função Renal',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF005b9f),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Estratificação de risco renal com CKD-EPI',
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
    );
  }

  Widget _buildWellsEngineTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Card de Boas-vindas
          Card(
            color: Colors.orange.withOpacity(0.1),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(
                    Icons.warning_rounded,
                    color: Colors.deepOrange,
                    size: 48,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Escala de Wells para TEP',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepOrange,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Estratificação de risco para tromboembolismo pulmonar',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),

          // Critérios
          const Text(
            'Selecione os Critérios Presentes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          _buildWellsCheckbox(
            'Sinais clínicos de TVP (edema, sensibilidade)',
            _wellsClinicalSignsTVP,
            3.0,
            (value) => setState(() => _wellsClinicalSignsTVP = value),
          ),
          _buildWellsCheckbox(
            'Frequência cardíaca > 100 bpm',
            _wellsHeartRateOver100,
            1.5,
            (value) => setState(() => _wellsHeartRateOver100 = value),
          ),
          _buildWellsCheckbox(
            'Frequência respiratória > 30 irpm',
            _wellsRespiratoryRateOver30,
            1.5,
            (value) => setState(() => _wellsRespiratoryRateOver30 = value),
          ),
          _buildWellsCheckbox(
            'Temperatura < 36°C',
            _wellsTemperatureUnder36,
            1.5,
            (value) => setState(() => _wellsTemperatureUnder36 = value),
          ),
          _buildWellsCheckbox(
            'Hemoptise',
            _wellsHemoptysis,
            1.0,
            (value) => setState(() => _wellsHemoptysis = value),
          ),
          _buildWellsCheckbox(
            'Sinais clínicos de TVP (perna afetada)',
            _wellsClinicalSignsDVT,
            3.0,
            (value) => setState(() => _wellsClinicalSignsDVT = value),
          ),
          _buildWellsCheckbox(
            'Doença venosa prévia ou TEP',
            _wellsPreviousDiseaseVeinOrPE,
            1.5,
            (value) => setState(() => _wellsPreviousDiseaseVeinOrPE = value),
          ),
          _buildWellsCheckbox(
            'Malignidade ativa',
            _wellsMalignancy,
            1.0,
            (value) => setState(() => _wellsMalignancy = value),
          ),

          const SizedBox(height: 20),

          // Botão de Calcular
          ElevatedButton.icon(
            onPressed: _calculateWells,
            icon: const Icon(Icons.calculate),
            label: const Text('Calcular Escore de Wells'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 12),
              backgroundColor: Colors.deepOrange,
            ),
          ),
          const SizedBox(height: 24),

          // Resultados
          if (_wellsScore != null && _wellsClassification != null) ...[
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
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildResultRow(
                      'Escore de Wells',
                      _wellsScore!.toStringAsFixed(1),
                      Colors.blue,
                    ),
                    const SizedBox(height: 8),
                    _buildResultRow(
                      'Classificação',
                      _wellsClassification!['risk'] as String,
                      _getWellsColor(_wellsClassification!['color'] as String),
                    ),
                    const SizedBox(height: 8),
                    _buildResultRow(
                      'Probabilidade de TEP',
                      _wellsClassification!['probability'] as String,
                      _getWellsColor(_wellsClassification!['color'] as String),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: _getWellsColor(
                              _wellsClassification!['color'] as String,
                            ).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: _getWellsColor(
                            _wellsClassification!['color'] as String,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Recomendação Clínica:',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _wellsClassification!['recommendation'] as String,
                            style: const TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildResultRow(
                      'Impacto SUS (30 dias)',
                      'R\$ ${(_wellsClassification!['susLevelSavings'] as double).toStringAsFixed(2)}',
                      (_wellsClassification!['susLevelSavings'] as double) >= 0
                          ? Colors.green
                          : Colors.red,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildWellsCheckbox(
    String label,
    bool value,
    double points,
    Function(bool) onChanged,
  ) {
    return CheckboxListTile(
      title: Text(label),
      subtitle: Text('${points.toStringAsFixed(1)} pontos'),
      value: value,
      onChanged: (newValue) {
        onChanged(newValue ?? false);
      },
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

  Color _getWellsColor(String color) {
    switch (color) {
      case 'green':
        return Colors.green;
      case 'orange':
        return Colors.orange;
      case 'red':
        return Colors.red;
      default:
        return Colors.blue;
    }
  }
}
