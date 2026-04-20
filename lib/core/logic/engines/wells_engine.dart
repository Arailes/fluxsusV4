/// Motor de cálculo para a Escala de Wells (Tromboembolismo Pulmonar)
class WellsEngine {
  /// Calcula o escore de Wells para avaliação de risco de TEP
  ///
  /// Parâmetros:
  /// - [clinicalSignsTVP]: Sinais clínicos de TVP (< 3 = 0 pontos, >= 3 = 3 pontos)
  /// - [heartRateOver100]: Frequência cardíaca > 100 bpm (sim = 1.5, não = 0)
  /// - [respiratoryRateOver30]: Frequência respiratória > 30 irpm (sim = 1.5, não = 0)
  /// - [temperatureUnder36]: Temperatura < 36°C (sim = 1.5, não = 0)
  /// - [hemoptysis]: Hemoptise (sim = 1, não = 0)
  /// - [clinicalSignsOfDeepVeinThrombosis]: Sinais clínicos de TVP (sim = 3, não = 0)
  /// - [previousDiseaseOfVeinorPE]: Doença venosa prévia ou TEP (sim = 1.5, não = 0)
  /// - [malignancy]: Malignidade (sim = 1, não = 0)
  ///
  /// Retorna:
  /// - O escore total de Wells
  static double calculateWellsScore({
    required bool clinicalSignsTVP,
    required bool heartRateOver100,
    required bool respiratoryRateOver30,
    required bool temperatureUnder36,
    required bool hemoptysis,
    required bool clinicalSignsDeepVeinThrombosis,
    required bool previousDiseaseVeinOrPE,
    required bool malignancy,
  }) {
    double score = 0.0;

    // Sinais clínicos de TVP
    if (clinicalSignsTVP) {
      score += 3.0;
    }

    // Frequência cardíaca > 100 bpm
    if (heartRateOver100) {
      score += 1.5;
    }

    // Frequência respiratória > 30 irpm
    if (respiratoryRateOver30) {
      score += 1.5;
    }

    // Temperatura < 36°C
    if (temperatureUnder36) {
      score += 1.5;
    }

    // Hemoptise
    if (hemoptysis) {
      score += 1.0;
    }

    // Sinais clínicos de TVP
    if (clinicalSignsDeepVeinThrombosis) {
      score += 3.0;
    }

    // Doença venosa prévia ou TEP
    if (previousDiseaseVeinOrPE) {
      score += 1.5;
    }

    // Malignidade
    if (malignancy) {
      score += 1.0;
    }

    return score;
  }

  /// Classifica o risco de TEP baseado no escore de Wells
  ///
  /// Classificação:
  /// - Baixo risco: <= 4 pontos (probabilidade de TEP < 2%)
  /// - Risco intermediário: 4-6 pontos (probabilidade de TEP < 30%)
  /// - Alto risco: > 6 pontos (probabilidade de TEP > 30%)
  static Map<String, dynamic> classifyPEProbability(double wellsScore) {
    if (wellsScore <= 4.0) {
      return {
        'risk': 'Baixo Risco',
        'probability': '< 2%',
        'recommendation': 'Considerar D-dímero de baixa sensibilidade ou TC sem contraste',
        'color': 'green',
        'susLevelSavings': 150.0, // Economia estimada em reais
      };
    } else if (wellsScore <= 6.0) {
      return {
        'risk': 'Risco Intermediário',
        'probability': '< 30%',
        'recommendation': 'Realizar TC angiografia pulmonar ou D-dímero seguido de TC',
        'color': 'orange',
        'susLevelSavings': 75.0,
      };
    } else {
      return {
        'risk': 'Alto Risco',
        'probability': '> 30%',
        'recommendation': 'Iniciar anticoagulação e realiar TC angiografia pulmonar urgente',
        'color': 'red',
        'susLevelSavings': -200.0, // Custo em vez de economia
      };
    }
  }

  /// Retorna recomendações clínicas detalhadas baseada no escore de Wells
  static String getClinicalRecommendations(double wellsScore) {
    if (wellsScore <= 4.0) {
      return '''
BAIXO RISCO (≤ 4 pontos)
• Probabilidade de TEP < 2%
• Considerar exclusão de TEP com D-dímero de alta sensibilidade
• Se D-dímero negativo: seguro excluir TEP em ambulatório
• Avaliar outras causas de dispneia
• Acompanhamento clínico em 48-72h se sintomas persistem
      ''';
    } else if (wellsScore <= 6.0) {
      return '''
RISCO INTERMEDIÁRIO (4-6 pontos)
• Probabilidade de TEP < 30%
• RECOMENDADO: TC angiografia de tórax com contraste IV
• ALTERNATIVA: D-dímero + TC conforme resultado
• Se TC negativa: seguro excluir TEP
• Monitorizar sinais de agravamento (dispneia, taquicardia, sincope)
      ''';
    } else {
      return '''
ALTO RISCO (> 6 pontos)
• Probabilidade de TEP > 30%
• ⚠️ EMERGÊNCIA: Considerar iniciar anticoagulação prévia a TC
• Realizar TC angiografia pulmonar URGENTE
• Se contraindição a contraste: considerar cintilografia V/P ou ecocardiograma
• Se TEP confirmada: unidade de terapia intensiva
• Monitorizar instabilidade hemodinâmica
      ''';
    }
  }

  /// Calcula o impacto econômico da estratificação de risco Wells no SUS
  static Map<String, double> calculateSUSEconomicImpact(
    double wellsScore,
    int patientsEvaluated,
  ) {
    final classification = classifyPEProbability(wellsScore);
    final costPerPatient = classification['susLevelSavings'] as double;

    return {
      'costPerPatient': costPerPatient,
      'totalCost30Days': costPerPatient * (patientsEvaluated / 30),
      'annualProjectionImpact': costPerPatient * 30 * patientsEvaluated,
    };
  }
}
